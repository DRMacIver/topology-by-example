/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Open Problems in Topology II, Chapters 57–61, 63–68, and 70

This module exhaustively formalizes 187 remaining genuinely open pure-topology problems from
*Open Problems in Topology II* (E. Pearl, ed., 2007), Chapters 57–61, 63–68, and 70, excluding all
problems already in the existing 744-problem catalogue and all problems resolved between 2007
and 2026 (such as Malykhin's problem, Gruenhage's 2009 theorem that monotonically compact Hausdorff
spaces are metrizable, Sakai's 2010 solution of Mizokami–Lin's `σ`-CF* pseudo-base conjecture,
Bell–Nagórko's product theorem for asymptotic property C, and open connected metrizable preimages
of first-countable connected spaces):

* **Chapter 57 (Chatyrko)**: Classical dimension theory (`dim`, `ind`, `Ind`, `Dg`, `trind`,
  `trInd`, manifolds, finite sum theorems, products, compactness degrees).
* **Chapter 58 (Fedorchuk)**: Weakly infinite-dimensional spaces, `m-C`, `∞-C`, `lf-C`, `w-C`,
  `w-m-C` hierarchies, hereditary non-`P` products, and Borst–Fedorchuk transfinite dimensions
  `dim_m`, `dim_{wm}`, and `Ind_m`.
* **Chapter 59 (Pasynkov)**: Dimension theory of compacta (homogeneous, Dugundji, Eberlein,
  Corson, Valdivia, and perfectly `κ`-normal compacta; dimension of compact products).
* **Chapter 60 (Lviv Seminar)**: Compact inverse semigroups, continuous means on scattered
  compacta, Baire-1 versus `F_σ`-measurable maps to `C_p([0,1])`, `AP`/`AM`/`AD`/`WAC` spaces,
  and Shchepin's normal functors on compact Hausdorff spaces.
* **Chapter 61 (Bizerte–Sfax–Tunis Seminar)**: Spectralifications, Jacobson/Goldman spectral
  spaces, regular homeomorphisms of Euclidean spaces, and pointwise periodic planar homeomorphisms.
* **Chapter 63 (Galway Topology Colloquium)**: Universal sets parameterized by topological classes,
  the embeddability poset of `ℝ` and the countable bottleneck problem, `MCP`/`nMCP`, `δ`-normality,
  Dowker squares, and sharp bases.
* **Chapter 64 (de Jager–Künzi)**: Anti-atoms, transitivity, and infima in the lattice of
  quasi-uniformities.
* **Chapter 65 (North Bay)**: Gutev's selection problems for `C`-spaces, parametric disjoint-disks
  properties and dimension-lowering factorizations, and Suslinian / rim-metrizable continua.
* **Chapter 66 (Moscow)**: Dimension of metrizable groups, free topological groups, Mal'tsev
  retracts, compact convex sets and affine function spaces, `C_k`-stratifiability, and compact
  `G`-extensions.
* **Chapter 67 (George Mason University)**: Weak P-points in remainders, image-realcompactness,
  inverse compactness, and basic homogeneity of topological vector spaces.
* **Chapter 68 (Shou Lin)**: Sequence-covering, `π`-maps, compact-covering maps, `cs*`-networks,
  Lašnev-type theorems for `Σ*`-spaces, `ℵ₀`-spaces, and `σ`-CF quasi-bases.
* **Chapter 70 (Soukup)**: Cardinal sequences of locally compact scattered Hausdorff spaces.

Every auxiliary predicate is declared as an `abbrev` so that every `def` in this module corresponds
one-to-one with a curated open problem in the metadata catalogue.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Opit2Ch57To70

/-! ### Auxiliary Predicates (`abbrev`) -/

/-- Brouwer's `Dimensionsgrad` `Dg(X) ≤ n` via closed cuts separating pairs of disjoint closed
sets (using a finite inductive ranking relation on subspaces of `X`). -/
abbrev BrouwerDgLe (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S → ∀ A B : Set X,
      IsClosed A → IsClosed B → Disjoint (S ∩ A) (S ∩ B) →
      ∃ C : Set X, IsClosed C ∧ Disjoint (S ∩ C) (S ∩ A) ∧ Disjoint (S ∩ C) (S ∩ B) ∧
        (∀ K : Set X, K ⊆ S → IsCompact K → IsConnected K →
          (K ∩ A).Nonempty → (K ∩ B).Nonempty → (K ∩ C).Nonempty) ∧
        R k (S ∩ C)

/-- Transfinite small inductive dimension `trind(X) ≤ α` for `α : Ordinal.{0}`, defined by a
well-founded ranking relation on subspaces (with `0` for empty and `1 + α` for `trind ≤ α`). -/
abbrev TransfiniteSmallIndLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
          ∃ γ < β, R γ ((S ∩ closure (S ∩ V)) \ V)

/-- Transfinite large inductive dimension `trInd(X) ≤ α` for `α : Ordinal.{0}`. -/
abbrev TransfiniteLargeIndLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ F U : Set X, IsClosed F → IsOpen U → S ∩ F ⊆ U →
        ∃ V : Set X, IsOpen V ∧ S ∩ F ⊆ V ∧ V ⊆ U ∧
          ∃ γ < β, R γ ((S ∩ closure (S ∩ V)) \ V)

/-- A connected Hausdorff topological `n`-manifold (not assumed metrizable or second-countable). -/
abbrev IsTopManifold (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ConnectedSpace X ∧
    ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Nonempty (↥U ≃ₜ (Fin n → ℝ))

/-- A product `X × Y` of Tychonoff spaces is *piecewise rectangular* (Pasynkov) if every finite
cozero cover has a `σ`-locally-finite refinement by clopen subsets of cozero rectangles. -/
abbrev IsPiecewiseRectangular (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ (k : ℕ) (W : Fin k → Set (X × Y)), (∀ i, IsCozeroSet (W i)) → (⋃ i, W i = univ) →
    ∃ 𝒱 : ℕ → Set (Set (X × Y)),
      (∀ n, LocallyFinite (fun V : 𝒱 n => V.val)) ∧
      (⋃ n, ⋃₀ 𝒱 n = univ) ∧
      ∀ n, ∀ V ∈ 𝒱 n, (∃ i, V ⊆ W i) ∧
        ∃ (A : Set X) (B : Set Y), IsCozeroSet A ∧ IsCozeroSet B ∧ V ⊆ A ×ˢ B ∧
          IsClopen ((Subtype.val : (A ×ˢ B : Set (X × Y)) → X × Y) ⁻¹' V)

/-- Small inductive compactness degree `cmp(X) ≤ n` (de Groot–Nishiura). -/
abbrev SmallCompactnessDegLe (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → IsCompact S) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S →
      ∀ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ R k ((S ∩ closure (S ∩ V)) \ V)

/-- Large inductive compactness degree `Cmp(X) ≤ n` (de Groot–Nishiura). -/
abbrev LargeCompactnessDegLe (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧
    (∀ S : Set X, R 0 S → IsCompact S) ∧
    (∀ S : Set X, R 1 S → SmallCompactnessDegLe 0 ↥S) ∧
    ∀ (k : ℕ) (S : Set X), 1 ≤ k → R (k + 1) S →
      ∀ F U : Set X, IsClosed F → IsOpen U → S ∩ F ⊆ U →
        ∃ V : Set X, IsOpen V ∧ S ∩ F ⊆ V ∧ V ⊆ U ∧ R k ((S ∩ closure (S ∩ V)) \ V)

/-- Compactness deficiency `def(X) ≤ n`: `X` has a metrizable compactification with remainder of
covering dimension at most `n`. -/
abbrev CompactnessDeficiencyLe (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
    CompactSpace Y ∧ MetrizableSpace Y ∧ IsEmbedding e ∧ Dense (range e) ∧
    CoveringDimLe n ↥((range e)ᶜ)

/-- A family `𝒰 : ι → Set (Set X)` of open covers of `X` is *essential* if no selection of
pairwise disjoint open refinements `𝒱 i` of `𝒰 i` covers `X`. -/
abbrev IsEssentialCoverFamily {X : Type} [TopologicalSpace X] {ι : Type}
    (𝒰 : ι → Set (Set X)) : Prop :=
  ¬ ∃ 𝒱 : ι → Set (Set X),
    (∀ i, (∀ V ∈ 𝒱 i, IsOpen V ∧ ∃ U ∈ 𝒰 i, V ⊆ U) ∧ (𝒱 i).PairwiseDisjoint id) ∧
    ⋃ i, ⋃₀ 𝒱 i = univ

/-- Fedorchuk's `m-C`-space (`m ≥ 2`): normal `T₁` space in which every sequence of open covers of
size at most `m` is inessential. -/
abbrev IsMCSpace (m : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ 𝒰 : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ ∧ (𝒰 n).Finite ∧ (𝒰 n).ncard ≤ m) →
      ¬ IsEssentialCoverFamily 𝒰

/-- Fedorchuk's `∞-C`-space: normal `T₁` space in which every sequence of finite open covers is
inessential. -/
abbrev IsInftyCSpace (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ 𝒰 : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ ∧ (𝒰 n).Finite) →
      ¬ IsEssentialCoverFamily 𝒰

/-- Fedorchuk's `lf-C`-space: normal `T₁` space in which every sequence of locally finite open
covers is inessential. -/
abbrev IsLfCSpace (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ 𝒰 : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ ∧
        LocallyFinite (fun U : 𝒰 n => U.val)) →
      ¬ IsEssentialCoverFamily 𝒰

/-- Addis–Gresham `C`-space: every sequence of open covers of `X` is inessential. -/
abbrev IsCSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X),
    (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ) → ¬ IsEssentialCoverFamily 𝒰

/-- A family of closed systems `Φ : ι → Set (Set X)` is *essential* if no choice of disjoint open
expansions `O i F ⊇ F` covers `X`. -/
abbrev IsEssentialClosedSystems {X : Type} [TopologicalSpace X] {ι : Type}
    (Φ : ι → Set (Set X)) : Prop :=
  (∃ i, (Φ i).Nonempty) ∧
    ¬ ∃ O : ι → Set X → Set X,
      (∀ i, (∀ F ∈ Φ i, IsOpen (O i F) ∧ F ⊆ O i F) ∧ (Φ i).PairwiseDisjoint (O i)) ∧
      ⋃ i, ⋃ F ∈ Φ i, O i F = univ

/-- Fedorchuk's `w-C`-space: collectionwise normal `T₁` space in which every sequence of discrete
closed families is inessential. -/
abbrev IsWeakCSpace (X : Type) [TopologicalSpace X] : Prop :=
  IsCollectionwiseNormal X ∧ T1Space X ∧
    ∀ Φ : ℕ → Set (Set X),
      (∀ n, (∀ F ∈ Φ n, IsClosed F) ∧ IsDiscreteFamily (fun F : Φ n => F.val)) →
      ¬ IsEssentialClosedSystems Φ

/-- Fedorchuk's `w-m-C`-space: normal `T₁` space in which every sequence of disjoint closed
families of size at most `m` is inessential. -/
abbrev IsWeakMCSpace (m : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ Φ : ℕ → Set (Set X),
      (∀ n, (∀ F ∈ Φ n, IsClosed F) ∧ (Φ n).PairwiseDisjoint id ∧
        (Φ n).Finite ∧ (Φ n).ncard ≤ m) →
      ¬ IsEssentialClosedSystems Φ

/-- Fedorchuk's `w-∞-C`-space: normal `T₁` space in which every sequence of finite disjoint closed
families is inessential. -/
abbrev IsWeakInftyCSpace (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ Φ : ℕ → Set (Set X),
      (∀ n, (∀ F ∈ Φ n, IsClosed F) ∧ (Φ n).PairwiseDisjoint id ∧ (Φ n).Finite) →
      ¬ IsEssentialClosedSystems Φ

/-- Borst's ordinal invariant `Ord M ≤ α` for a family `M` of nonempty finite subsets of `L`. -/
abbrev BorstOrdLe {L : Type} (M : Set (Set L)) (α : Ordinal.{0}) : Prop :=
  ∃ r : Set L → Ordinal.{0}, r ∅ ≤ α ∧
    (∀ σ : Set L, σ.Finite →
      (∃ τ : Set L, τ.Finite ∧ τ.Nonempty ∧ Disjoint σ τ ∧ σ ∪ τ ∈ M) → 0 < r σ) ∧
    ∀ (σ : Set L) (a : L), σ.Finite → a ∉ σ →
      (∃ τ : Set L, τ.Finite ∧ τ.Nonempty ∧ Disjoint (insert a σ) τ ∧ insert a σ ∪ τ ∈ M) →
      r (insert a σ) < r σ

/-- Borst–Fedorchuk transfinite covering dimension `dim_m(X) ≤ α` (`m ≥ 2`). -/
abbrev TransfiniteDimMLe (m : ℕ) (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  BorstOrdLe
    {σ : Set (Fin m → Set X) | σ.Finite ∧ σ.Nonempty ∧
      (∀ u ∈ σ, (∀ i, IsOpen (u i)) ∧ ⋃ i, u i = univ) ∧
      IsEssentialCoverFamily (fun u : σ => range u.val)} α

/-- Borst–Fedorchuk transfinite covering dimension `dim_∞(X) ≤ α`. -/
abbrev TransfiniteDimInftyLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  BorstOrdLe
    {σ : Set (Σ k : ℕ, Fin k → Set X) | σ.Finite ∧ σ.Nonempty ∧
      (∀ u ∈ σ, (∀ i, IsOpen (u.snd i)) ∧ ⋃ i, u.snd i = univ) ∧
      IsEssentialCoverFamily (fun u : σ => range u.val.snd)} α

/-- Fedorchuk's weak transfinite covering dimension `dim_{wm}(X) ≤ α` (`m ≥ 2`). -/
abbrev TransfiniteDimWmLe (m : ℕ) (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  BorstOrdLe
    {σ : Set (Fin m → Set X) | σ.Finite ∧ σ.Nonempty ∧
      (∀ f ∈ σ, (∀ i, IsClosed (f i)) ∧ Pairwise (fun i j => Disjoint (f i) (f j))) ∧
      IsEssentialClosedSystems (fun f : σ => range f.val)} α

/-- Fedorchuk's weak transfinite covering dimension `dim_{w∞}(X) ≤ α`. -/
abbrev TransfiniteDimWInftyLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  BorstOrdLe
    {σ : Set (Σ k : ℕ, Fin k → Set X) | σ.Finite ∧ σ.Nonempty ∧
      (∀ f ∈ σ, (∀ i, IsClosed (f.snd i)) ∧ Pairwise (fun i j => Disjoint (f.snd i) (f.snd j))) ∧
      IsEssentialClosedSystems (fun f : σ => range f.val.snd)} α

/-- Fedorchuk's large transfinite inductive dimension `Ind_m(X) ≤ α` (`m ≥ 2`) via `m`-covering
pairs. -/
abbrev TransfiniteIndMLe (m : ℕ) (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ (U F : Fin m → Set X),
        (∀ i, IsOpen (U i) ∧ IsClosed (F i) ∧ S ∩ F i ⊆ U i) →
        (S ⊆ ⋃ i, U i) →
        Pairwise (fun i j => Disjoint (S ∩ F i) (S ∩ F j)) →
        ∃ O : Fin m → Set X,
          (∀ i, IsOpen (O i) ∧ S ∩ F i ⊆ O i ∧ O i ⊆ U i) ∧
          Pairwise (fun i j => Disjoint (S ∩ O i) (S ∩ O j)) ∧
          ∃ γ < β, R γ (S \ ⋃ i, O i)

/-- Fedorchuk's large transfinite inductive dimension `Ind_∞(X) ≤ α` via finite covering pairs. -/
abbrev TransfiniteIndInftyLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ (k : ℕ) (U F : Fin k → Set X),
        (∀ i, IsOpen (U i) ∧ IsClosed (F i) ∧ S ∩ F i ⊆ U i) →
        (S ⊆ ⋃ i, U i) →
        Pairwise (fun i j => Disjoint (S ∩ F i) (S ∩ F j)) →
        ∃ O : Fin k → Set X,
          (∀ i, IsOpen (O i) ∧ S ∩ F i ⊆ O i ∧ O i ⊆ U i) ∧
          Pairwise (fun i j => Disjoint (S ∩ O i) (S ∩ O j)) ∧
          ∃ γ < β, R γ (S \ ⋃ i, O i)

/-- A compact Hausdorff space `X` is *Dugundji* if it is an absolute extensor for zero-dimensional
compact Hausdorff spaces. -/
abbrev IsDugundjiCompact (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧
    ∀ (Z : Type) [TopologicalSpace Z], CompactSpace Z → T2Space Z → CoveringDimLe 0 Z →
      ∀ (C : Set Z), IsClosed C → ∀ f : C → X, Continuous f →
        ∃ g : Z → X, Continuous g ∧ ∀ c : C, g c.val = f c

/-- A space `X` is *perfectly `κ`-normal* (Shchepin) if the closure of every open set is a zero
set. -/
abbrev IsPerfectlyKappaNormal (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsOpen U → IsZeroSet (closure U)

/-- A compact Hausdorff topological inverse semigroup (continuous multiplication and continuous
unique inverse operation). -/
abbrev IsCompactInverseSemigroup (S : Type) [Semigroup S] [TopologicalSpace S] : Prop :=
  CompactSpace S ∧ T2Space S ∧ Continuous (fun p : S × S => p.1 * p.2) ∧
    ∃ inv : S → S, Continuous inv ∧
      ∀ x : S, x * inv x * x = x ∧ inv x * x * inv x = inv x ∧
        ∀ y : S, x * y * x = x → y * x * y = y → y = inv x

/-- Maximal Clifford subsemigroup of an inverse semigroup `S`: elements commuting with all
idempotents. -/
abbrev maxCliffordSet (S : Type) [Semigroup S] : Set S :=
  {x : S | ∀ e : S, e * e = e → x * e = e * x}

/-- Set of idempotents of a semigroup `S`. -/
abbrev idempotentSet (S : Type) [Semigroup S] : Set S :=
  {e : S | e * e = e}

/-- Approximation by sets with property `P` (`AP`-space for `P`, Banakh). -/
abbrev IsAPFor {X : Type} [TopologicalSpace X] (P : Set X → Prop) : Prop :=
  ∀ B : Set X, ∀ x ∈ closure B \ B, ∃ C ⊆ B, P C ∧ x ∈ closure C

/-- Weak approximation by sets with property `P` (`WAP`-space for `P`). -/
abbrev IsWAPFor {X : Type} [TopologicalSpace X] (P : Set X → Prop) : Prop :=
  ∀ B : Set X, ¬ IsClosed B → ∃ x ∈ closure B \ B, ∃ C ⊆ B, P C ∧ x ∈ closure C

/-- Universal property characterizing the Markov free topological group `F(X)` of a Tychonoff space
`X`. -/
abbrev IsMarkovFreeTopGroup (X : Type) [TopologicalSpace X]
    (F : Type) [Group F] [TopologicalSpace F] : Prop :=
  IsTopologicalGroup F ∧ T2Space F ∧
    ∃ ι : X → F, IsEmbedding ι ∧
      ∀ (G : Type) [Group G] [TopologicalSpace G],
        IsTopologicalGroup G → T2Space G → ∀ f : X → G, Continuous f →
          ∃! φ : F →* G, Continuous φ ∧ ∀ x : X, φ (ι x) = f x

/-- Shchepin's conditions for a normal endofunctor on compact Hausdorff spaces (extended trivially
to arbitrary spaces in `Type`, with all conditions enforced on `CompactSpace X ∧ T2Space X`). -/
abbrev IsNormalCompFunctor
    (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y) : Prop :=
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    @CompactSpace (FObj X) (FTop X) ∧ @T2Space (FObj X) (FTop X)) ∧
  (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    ∀ f : X → Y, Continuous f → @Continuous (FObj X) (FObj Y) (FTop X) (FTop Y) (FMap f)) ∧
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    FMap (id : X → X) = id) ∧
  (∀ (X Y Z : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y → CompactSpace Z → T2Space Z →
    ∀ (f : X → Y) (g : Y → Z), Continuous f → Continuous g →
      FMap (g ∘ f) = FMap g ∘ FMap f) ∧
  (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    ∀ f : X → Y, IsEmbedding f → @IsEmbedding (FObj X) (FObj Y) (FTop X) (FTop Y) (FMap f)) ∧
  (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    ∀ f : X → Y, Continuous f → Surjective f → Surjective (FMap f)) ∧
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    Infinite X → @topWeight (FObj X) (FTop X) = topWeight X) ∧
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (Subsingleton X → Subsingleton (FObj X)) ∧
    (IsEmpty X → IsEmpty (FObj X)) ∧ (Nonempty X → Nonempty (FObj X))) ∧
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    ∀ (ι : Type) (A : ι → Set X), (∀ i, IsClosed (A i)) →
      range (FMap (Subtype.val : ↥(⋂ i, A i) → X)) =
        ⋂ i, range (FMap (Subtype.val : ↥(A i) → X))) ∧
  (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    ∀ (f : X → Y) (A : Set Y), Continuous f → IsClosed A →
      range (FMap (Subtype.val : ↥(f ⁻¹' A) → X)) =
        FMap f ⁻¹' range (FMap (Subtype.val : ↥A → Y))) ∧
  (∀ (I : Type) [Preorder I], (∀ i j : I, ∃ k : I, i ≤ k ∧ j ≤ k) →
    ∀ (X : I → Type) [∀ i, TopologicalSpace (X i)],
    (∀ i, CompactSpace (X i) ∧ T2Space (X i)) →
    ∀ (p : ∀ i j : I, i ≤ j → X j → X i),
      (∀ i j h, Continuous (p i j h)) →
      (∀ i, p i i le_rfl = id) →
      (∀ i j k hij hjk, p i j hij ∘ p j k hjk = p i k (hij.trans hjk)) →
      let L := {x : ∀ i, X i // ∀ i j h, p i j h (x j) = x i}
      let tProd : TopologicalSpace (∀ i, FObj (X i)) :=
        ⨅ i : I, TopologicalSpace.induced (fun y : ∀ j, FObj (X j) => y i) (FTop (X i))
      @IsEmbedding (FObj L) (∀ i, FObj (X i)) (FTop L) tProd
        (fun z i => FMap (fun x : L => x.val i) z) ∧
      range (fun z i => FMap (fun x : L => x.val i) z) =
        {y : ∀ i, FObj (X i) | ∀ i j h, FMap (p i j h) (y j) = y i})

/-- A `τ`-normal functor (for a cardinal `τ > ℵ₀`): satisfies all normality conditions except
weight preservation, and maps every compact metrizable space to a space of weight at most `τ`. -/
abbrev IsTauNormalCompFunctor (τ : Cardinal.{0})
    (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y) : Prop :=
  ℵ₀ < τ ∧
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    @CompactSpace (FObj X) (FTop X) ∧ @T2Space (FObj X) (FTop X)) ∧
  (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    ∀ f : X → Y, Continuous f → @Continuous (FObj X) (FObj Y) (FTop X) (FTop Y) (FMap f)) ∧
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    FMap (id : X → X) = id) ∧
  (∀ (X Y Z : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y → CompactSpace Z → T2Space Z →
    ∀ (f : X → Y) (g : Y → Z), Continuous f → Continuous g →
      FMap (g ∘ f) = FMap g ∘ FMap f) ∧
  (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    ∀ f : X → Y, IsEmbedding f → @IsEmbedding (FObj X) (FObj Y) (FTop X) (FTop Y) (FMap f)) ∧
  (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    ∀ f : X → Y, Continuous f → Surjective f → Surjective (FMap f)) ∧
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    @topWeight (FObj X) (FTop X) ≤ τ) ∧
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (Subsingleton X → Subsingleton (FObj X)) ∧
    (IsEmpty X → IsEmpty (FObj X)) ∧ (Nonempty X → Nonempty (FObj X))) ∧
  (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    ∀ (ι : Type) (A : ι → Set X), (∀ i, IsClosed (A i)) →
      range (FMap (Subtype.val : ↥(⋂ i, A i) → X)) =
        ⋂ i, range (FMap (Subtype.val : ↥(A i) → X))) ∧
  (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    ∀ (f : X → Y) (A : Set Y), Continuous f → IsClosed A →
      range (FMap (Subtype.val : ↥(f ⁻¹' A) → X)) =
        FMap f ⁻¹' range (FMap (Subtype.val : ↥A → Y))) ∧
  (∀ (I : Type) [Preorder I], (∀ i j : I, ∃ k : I, i ≤ k ∧ j ≤ k) →
    ∀ (X : I → Type) [∀ i, TopologicalSpace (X i)],
    (∀ i, CompactSpace (X i) ∧ T2Space (X i)) →
    ∀ (p : ∀ i j : I, i ≤ j → X j → X i),
      (∀ i j h, Continuous (p i j h)) →
      (∀ i, p i i le_rfl = id) →
      (∀ i j k hij hjk, p i j hij ∘ p j k hjk = p i k (hij.trans hjk)) →
      let L := {x : ∀ i, X i // ∀ i j h, p i j h (x j) = x i}
      let tProd : TopologicalSpace (∀ i, FObj (X i)) :=
        ⨅ i : I, TopologicalSpace.induced (fun y : ∀ j, FObj (X j) => y i) (FTop (X i))
      @IsEmbedding (FObj L) (∀ i, FObj (X i)) (FTop L) tProd
        (fun z i => FMap (fun x : L => x.val i) z) ∧
      range (fun z i => FMap (fun x : L => x.val i) z) =
        {y : ∀ i, FObj (X i) | ∀ i j h, FMap (p i j h) (y j) = y i})

/-- Bicommutativity of an endofunctor on `Comp`: preserves bicommutative (pullback-surjective)
squares of compact Hausdorff spaces. -/
abbrev IsBicommutativeFunctor
    (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y) : Prop :=
  ∀ (X Y Z T : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [TopologicalSpace T],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    CompactSpace Z → T2Space Z → CompactSpace T → T2Space T →
    ∀ (f : X → Y) (g : X → Z) (h : Y → T) (u : Z → T),
      Continuous f → Continuous g → Continuous h → Continuous u →
      (∀ x, h (f x) = u (g x)) →
      (∀ (y : Y) (z : Z), h y = u z → ∃ x : X, f x = y ∧ g x = z) →
      ∀ (y : FObj Y) (z : FObj Z), FMap h y = FMap u z →
        ∃ x : FObj X, FMap f x = y ∧ FMap g x = z

/-- Openness of an endofunctor on `Comp`: preserves open continuous surjections. -/
abbrev IsOpenFunctor
    (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y) : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    ∀ f : X → Y, Continuous f → IsOpenMap f → Surjective f →
      @IsOpenMap (FObj X) (FObj Y) (FTop X) (FTop Y) (FMap f)

/-- Open-bicommutativity of an endofunctor on `Comp`: preserves squares whose characteristic map
into the pullback is open and surjective. -/
abbrev IsOpenBicommutativeFunctor
    (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y) : Prop :=
  ∀ (X Y Z T : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] [TopologicalSpace T],
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    CompactSpace Z → T2Space Z → CompactSpace T → T2Space T →
    ∀ (f : X → Y) (g : X → Z) (h : Y → T) (u : Z → T),
      Continuous f → Continuous g → Continuous h → Continuous u →
      (hcomm : ∀ x, h (f x) = u (g x)) →
      let P := {p : Y × Z // h p.1 = u p.2}
      let χ : X → P := fun x => ⟨(f x, g x), hcomm x⟩
      (Surjective χ ∧ IsOpenMap χ) →
      let tYZ : TopologicalSpace (FObj Y × FObj Z) :=
        @instTopologicalSpaceProd (FObj Y) (FObj Z) (FTop Y) (FTop Z)
      let FP := {p : FObj Y × FObj Z // FMap h p.1 = FMap u p.2}
      let tFP : TopologicalSpace FP := TopologicalSpace.induced Subtype.val tYZ
      (∀ (y : FObj Y) (z : FObj Z), FMap h y = FMap u z →
        ∃ x : FObj X, FMap f x = y ∧ FMap g x = z) ∧
      ∀ U : Set (FObj X), @IsOpen (FObj X) (FTop X) U →
        @IsOpen FP tFP {p : FP | ∃ x ∈ U, FMap f x = p.val.1 ∧ FMap g x = p.val.2}

/-- A topological space `X` is *semispectral* (Hochster) if the intersection of any two compact
open subsets is compact. -/
abbrev IsSemispectralSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ U V : Set X, IsCompact U → IsOpen U → IsCompact V → IsOpen V → IsCompact (U ∩ V)

/-- An open subset `U` of `X` is *intersection compact open (ICO)* (Hochster; Echi–Marzougui–Salhi,
*Open Problems in Topology II*, Ch. 61, p. 670) if `U ∩ Q` is compact for every compact open `Q`. -/
abbrev IsIcoSet {X : Type} [TopologicalSpace X] (U : Set X) : Prop :=
  IsOpen U ∧ ∀ Q : Set X, IsCompact Q → IsOpen Q → IsCompact (U ∩ Q)

/-- A map `f : X → Y` between semispectral spaces is *spectral* (Hochster; OPIT II, Ch. 61,
p. 670) if it is continuous and preimages of ICO sets are ICO sets. -/
abbrev IsSpectralMap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ ∀ U : Set Y, IsIcoSet U → IsIcoSet (f ⁻¹' U)

/-- A semispectral space is *H-spectralifiable* (Hochster; OPIT II, Ch. 61, p. 671) if it is `T₀`
and admits a basis of ICO sets. -/
abbrev IsHSpectralifiable (X : Type) [TopologicalSpace X] : Prop :=
  T0Space X ∧ IsSemispectralSpace X ∧
    ∃ B : Set (Set X), IsTopologicalBasis B ∧ ∀ U ∈ B, IsIcoSet U

/-- A *Jacobson spectral* (`jacspectral`) space: a spectral space in which every closed subset is
the closure of its closed points. -/
abbrev IsJacSpectralSpace (X : Type) [TopologicalSpace X] : Prop :=
  IsSpectralSpace X ∧ ∀ F : Set X, IsClosed F → F = closure {x ∈ F | IsClosed ({x} : Set X)}

/-- A *goldspectral* space is compact, has locally closed points, and has a basis of compact
open sets closed under binary intersections (Echi–Marzougui–Salhi, OPIT II, p. 670). -/
abbrev IsGoldSpectralSpace (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧
    (∀ x : X, ∃ U : Set X, IsOpen U ∧ closure ({x} : Set X) ∩ U = {x}) ∧
    ∃ B : Set (Set X), IsTopologicalBasis B ∧ (∀ U ∈ B, IsOpen U ∧ IsCompact U) ∧
      ∀ U ∈ B, ∀ V ∈ B, U ∩ V ∈ B

/-- An *open universal* for `X` parameterized by `Y`: an open subset `U ⊆ Y × X` whose slices
sweep out all open subsets of `X`. -/
abbrev HasOpenUniversal (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ U : Set (Y × X), IsOpen U ∧
    ∀ V : Set X, IsOpen V → ∃ y : Y, {x : X | (y, x) ∈ U} = V

/-- A *zero-set universal* for `X` parameterized by `Y`. -/
abbrev HasZeroSetUniversal (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ Z : Set (Y × X), IsZeroSet Z ∧
    ∀ A : Set X, IsZeroSet A → ∃ y : Y, {x : X | (y, x) ∈ Z} = A

/-- A *continuous function universal* for `X` parameterized by `Y`. -/
abbrev HasContinuousUniversal (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ F : Y × X → ℝ, Continuous F ∧
    ∀ f : X → ℝ, Continuous f → ∃ y : Y, ∀ x : X, F (y, x) = f x

/-- An *open `F_σ` universal* for `X` parameterized by `Y`. -/
abbrev HasOpenFSigmaUniversal (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ U : Set (Y × X), IsOpen U ∧
    (∃ F : ℕ → Set (Y × X), (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = U) ∧
    ∀ V : Set X, IsOpen V → (∃ K : ℕ → Set X, (∀ n, IsClosed (K n)) ∧ ⋃ n, K n = V) →
      ∃ y : Y, {x : X | (y, x) ∈ U} = V

/-- Finite Borel class `Σ⁰_{n+1}(X)` (starting from `Σ⁰_1` = open sets) via a finite ranking
predicate. -/
abbrev IsFiniteBorelSigma (n : ℕ) {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ R : ℕ → Set X → Prop, R n A ∧ (∀ S : Set X, R 0 S → IsOpen S) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S →
      ∃ C : ℕ → Set X, (∀ m, R k (C m)ᶜ) ∧ ⋃ m, C m = S

/-- The Borel class `Σ⁰_ω(X)`: countable unions of finite-level Borel sets. -/
abbrev IsSigmaOmegaSet {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ (n : ℕ → ℕ) (B : ℕ → Set X), (∀ k, IsFiniteBorelSigma (n k) (B k)ᶜ) ∧ ⋃ k, B k = A

/-- A `Σ⁰_ω` universal for `X` parameterized by `Y`. -/
abbrev HasSigmaOmegaUniversal (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ U : Set (Y × X), IsSigmaOmegaSet U ∧
    ∀ V : Set X, IsSigmaOmegaSet V → ∃ y : Y, {x : X | (y, x) ∈ U} = V

/-- Nowhere-dense monotonically countably paracompact (`nMCP`, Haynes). -/
abbrev IsNowhereDenseMCP (X : Type) [TopologicalSpace X] : Prop :=
  ∃ U : ℕ → Set X → Set X,
    (∀ n D, IsClosed D → IsOpen (U n D) ∧ D ⊆ U n D) ∧
    (∀ n D E, IsClosed D → IsClosed E → E ⊆ D → U n E ⊆ U n D) ∧
    ∀ D : ℕ → Set X, (∀ n, IsClosed (D n) ∧ IsNowhereDense (D n)) →
      Antitone D → (⋂ n, D n = ∅) → ⋂ n, closure (U n (D n)) = ∅

/-- A subset `D ⊆ X` is a *regular `G_δ`* set if `D = ⋂ n, U n = ⋂ n, closure (U n)` for a
sequence of open sets `U n`. -/
abbrev IsRegularGDelta {X : Type} [TopologicalSpace X] (D : Set X) : Prop :=
  ∃ U : ℕ → Set X, (∀ n, IsOpen (U n)) ∧ (⋂ n, U n = D) ∧ (⋂ n, closure (U n) = D)

/-- A space `X` is *`δ`-normal* (Mack) if every pair of disjoint closed sets, one of which is a
regular `G_δ`, can be separated by disjoint open sets. -/
abbrev IsDeltaNormal (X : Type) [TopologicalSpace X] : Prop :=
  ∀ C D : Set X, IsClosed C → IsClosed D → IsRegularGDelta D → Disjoint C D →
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ C ⊆ U ∧ D ⊆ V ∧ Disjoint U V

/-- A space `X` is *monotonically `δ`-normal* (`mδn`, Haynes). -/
abbrev IsMonotonicallyDeltaNormal (X : Type) [TopologicalSpace X] : Prop :=
  ∃ H : Set X → Set X → Set X,
    (∀ C D, IsClosed C → IsClosed D → (IsRegularGDelta C ∨ IsRegularGDelta D) →
      Disjoint C D → IsOpen (H C D) ∧ C ⊆ H C D ∧ Disjoint (closure (H C D)) D) ∧
    ∀ C C' D D', IsClosed C → IsClosed C' → IsClosed D → IsClosed D' →
      (IsRegularGDelta C ∨ IsRegularGDelta D) → (IsRegularGDelta C' ∨ IsRegularGDelta D') →
      Disjoint C D → Disjoint C' D' → C ⊆ C' → D' ⊆ D → H C D ⊆ H C' D'

/-- A space `X` has a *sharp base* (Alleche–Arhangel'skii–Calbrix). -/
abbrev HasSharpBase (X : Type) [TopologicalSpace X] : Prop :=
  ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧
    ∀ (x : X) (b : ℕ → Set X), Injective b → (∀ n, b n ∈ ℬ ∧ x ∈ b n) →
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n : ℕ, (⋂ k ≤ n, b k) ⊆ U

/-- A space `X` has a *uniform base* (Alexandroff). -/
abbrev HasUniformBase (X : Type) [TopologicalSpace X] : Prop :=
  ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧
    ∀ (x : X) (b : ℕ → Set X), Injective b → (∀ n, b n ∈ ℬ ∧ x ∈ b n) →
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ n : ℕ, b n ⊆ U

/-- A filter `𝒬` on `X × X` is a *quasi-uniformity* on `X`. -/
abbrev IsQuasiUniformity {X : Type} (𝒬 : Filter (X × X)) : Prop :=
  (∀ U ∈ 𝒬, ∀ x : X, (x, x) ∈ U) ∧
  ∀ U ∈ 𝒬, ∃ V ∈ 𝒬, ∀ x y z : X, (x, y) ∈ V → (y, z) ∈ V → (x, z) ∈ U

/-- A quasi-uniformity `𝒬` is *transitive* if it has a base of transitive entourages. -/
abbrev IsTransitiveQuasiUniformity {X : Type} (𝒬 : Filter (X × X)) : Prop :=
  IsQuasiUniformity 𝒬 ∧
    ∀ U ∈ 𝒬, ∃ V ∈ 𝒬, V ⊆ U ∧ ∀ x y z : X, (x, y) ∈ V → (y, z) ∈ V → (x, z) ∈ V

/-- A quasi-uniformity `𝒬` is an *anti-atom* (coatom) of `(q(X), ⊆)` if it is strictly coarser
than the discrete uniformity and maximal with that property. -/
abbrev IsAntiAtomQuasiUniformity {X : Type} (𝒬 : Filter (X × X)) : Prop :=
  IsQuasiUniformity 𝒬 ∧ ({p : X × X | p.1 = p.2} ∉ 𝒬) ∧
    ∀ ℛ : Filter (X × X), IsQuasiUniformity ℛ → (∀ U ∈ 𝒬, U ∈ ℛ) →
      ({p : X × X | p.1 = p.2} ∉ ℛ) → ℛ = 𝒬

/-- Lower semicontinuous nonempty-compact-valued set-valued map `ϕ : Y → 𝒞(X)`. -/
abbrev IsLscCompactValued {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (ϕ : Y → Set X) : Prop :=
  (∀ y : Y, IsCompact (ϕ y) ∧ (ϕ y).Nonempty) ∧
  ∀ U : Set X, IsOpen U → IsOpen {y : Y | (ϕ y ∩ U).Nonempty}

/-- Upper semicontinuous nonempty-compact-valued set-valued map `θ : Y → 𝒞(X)`. -/
abbrev IsUscCompactValued {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (θ : Y → Set X) : Prop :=
  (∀ y : Y, IsCompact (θ y) ∧ (θ y).Nonempty) ∧
  ∀ U : Set X, IsOpen U → IsOpen {y : Y | θ y ⊆ U}

/-- Two continuous maps `f, g : Z → X` are `𝒰`-homotopic with respect to an open cover `𝒰`. -/
abbrev AreCoverHomotopic {Z X : Type} [TopologicalSpace Z] [TopologicalSpace X]
    (𝒰 : Set (Set X)) (f g : Z → X) : Prop :=
  ∃ H : Z × unitInterval → X, Continuous H ∧
    (∀ z : Z, H (z, 0) = f z) ∧ (∀ z : Z, H (z, 1) = g z) ∧
    ∀ z : Z, ∃ U ∈ 𝒰, ∀ t : unitInterval, H (z, t) ∈ U

/-- Banakh–Valov parametric disjoint-disks property `m-DD^{n, k}` on a space `X`. -/
abbrev HasParametricDisjointDisks (m n k : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∀ (f : (Fin m → unitInterval) × (Fin n → unitInterval) → X)
      (g : (Fin m → unitInterval) × (Fin k → unitInterval) → X),
      Continuous f → Continuous g →
      ∃ (f' : (Fin m → unitInterval) × (Fin n → unitInterval) → X)
        (g' : (Fin m → unitInterval) × (Fin k → unitInterval) → X),
        Continuous f' ∧ Continuous g' ∧
        AreCoverHomotopic 𝒰 f f' ∧ AreCoverHomotopic 𝒰 g g' ∧
        ∀ z : Fin m → unitInterval,
          Disjoint (range (fun u => f' (z, u))) (range (fun v => g' (z, v)))

/-- A continuum `X` is *Suslinian* (Lelek) if it contains no uncountable pairwise disjoint family
of nondegenerate subcontinua. -/
abbrev IsSuslinianContinuum (X : Type) [TopologicalSpace X] : Prop :=
  IsContinuum X ∧
    ∀ 𝒞 : Set (Set X),
      (∀ K ∈ 𝒞, IsCompact K ∧ IsConnected K ∧ K.Nontrivial) →
      𝒞.PairwiseDisjoint id → 𝒞.Countable

/-- The *Suslinian number* `Sln(X)` of a compact Hausdorff space `X`: supremum of cardinalities
of pairwise disjoint families of nondegenerate subcontinua of `X`. -/
noncomputable abbrev suslinianNumber (X : Type) [TopologicalSpace X] : Cardinal.{0} :=
  sSup {κ : Cardinal.{0} | ∃ 𝒞 : Set (Set X),
    (∀ K ∈ 𝒞, IsCompact K ∧ IsConnected K ∧ K.Nontrivial) ∧
    𝒞.PairwiseDisjoint id ∧ #𝒞 = κ}

/-- The *rim-weight* `rim-w(X)`: minimum over topological bases `ℬ` of `sup_{U ∈ ℬ} w(∂U)`. -/
noncomputable abbrev rimWeight (X : Type) [TopologicalSpace X] : Cardinal.{0} :=
  sInf {κ : Cardinal.{0} | ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧
    ∀ U ∈ ℬ, topWeight ↥(frontier U) ≤ κ}

/-- A space `X` is *rim-`P`* if it has a topological basis whose boundaries satisfy `P`. -/
abbrev IsRimProp (P : ∀ (Y : Type) [TopologicalSpace Y], Prop)
    (X : Type) [TopologicalSpace X] : Prop :=
  ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧ ∀ U ∈ ℬ, P ↥(frontier U)

/-- A Hausdorff real topological vector space (continuous addition, negation, and `ℝ`-scaling). -/
abbrev IsRealTVS (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V] : Prop :=
  T2Space V ∧ Continuous (fun p : V × V => p.1 + p.2) ∧ Continuous (fun v : V => -v) ∧
  Continuous (fun p : ℝ × V => p.1 • p.2)

/-- A subset `K` of a real vector space `V` is *convex*. -/
abbrev IsConvexSet {V : Type} [AddCommGroup V] [Module ℝ V] (K : Set V) : Prop :=
  ∀ x ∈ K, ∀ y ∈ K, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x + (1 - t) • y ∈ K

/-- A Hausdorff locally convex real topological vector space. -/
abbrev IsLocallyConvexRealTVS (V : Type) [AddCommGroup V] [Module ℝ V]
    [TopologicalSpace V] : Prop :=
  IsRealTVS V ∧
    ∀ U : Set V, IsOpen U → (0 : V) ∈ U →
      ∃ W : Set V, IsOpen W ∧ (0 : V) ∈ W ∧ W ⊆ U ∧ IsConvexSet W

/-- The set of extreme points `E(K)` of a convex subset `K` of a real vector space `V`. -/
abbrev extremePoints {V : Type} [AddCommGroup V] [Module ℝ V] (K : Set V) : Set V :=
  {x ∈ K | ∀ y ∈ K, ∀ z ∈ K, ∀ t : ℝ, 0 < t → t < 1 → t • y + (1 - t) • z = x → y = x ∧ z = x}

/-- Continuous real-valued affine functions on a convex subset `K ⊆ V`. -/
abbrev IsContinuousAffineOn {V : Type} [AddCommGroup V] [Module ℝ V] [TopologicalSpace V]
    (K : Set V) (f : K → ℝ) : Prop :=
  Continuous f ∧
    ∀ (x y : K) (t : ℝ), 0 ≤ t → t ≤ 1 →
      ∀ (hmem : t • x.val + (1 - t) • y.val ∈ K),
      f ⟨t • x.val + (1 - t) • y.val, hmem⟩ = t * f x + (1 - t) * f y

/-- Matveev's *inverse compactness*: every independent family of closed sets has nonempty
intersection. -/
abbrev IsInverselyCompact (X : Type) [TopologicalSpace X] : Prop :=
  ∀ ℱ : Set (Set X), (∀ F ∈ ℱ, IsClosed F) →
    (∀ A B : Set (Set X), A.Finite → B.Finite → A ⊆ ℱ → B ⊆ ℱ →
      Disjoint A B → ((⋂ F ∈ A, F) ∩ (⋂ G ∈ B, Gᶜ)).Nonempty) →
    (⋂₀ ℱ).Nonempty

/-- A continuous surjection `f : X → Y` is *sequence-covering* (Gruenhage–Michael–Tanaka) if
every convergent sequence together with its limit in `Y` is the image of a compact subset of
`X`. -/
abbrev IsSequenceCoveringMap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ (s : ℕ → Y) (y : Y), Tendsto s atTop (𝓝 y) →
      ∃ K : Set X, IsCompact K ∧ f '' K = insert y (range s)

/-- A continuous surjection `f : (X, d) → Y` from a metric space is a *`π`-map* (Ponomarev) if
`d(f⁻¹(y), X \ f⁻¹(U)) > 0` for every open neighborhood `U` of `y`. -/
abbrev IsPiMap {X Y : Type} [MetricSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
    ∀ (y : Y) (U : Set Y), IsOpen U → y ∈ U →
      ∃ ε : ℝ, 0 < ε ∧ ∀ x ∈ f ⁻¹' {y}, ∀ z ∈ (f ⁻¹' U)ᶜ, ε ≤ dist x z

/-- A family `P` of subsets of `X` is *point-regular* (Alexandroff) if for every open `U ∋ x`,
only finitely many members of `P` contain `x` without lying inside `U`. -/
abbrev IsPointRegularFamily {X : Type} [TopologicalSpace X] (P : Set (Set X)) : Prop :=
  ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → {A ∈ P | x ∈ A ∧ ¬ A ⊆ U}.Finite

/-- A family `P` of subsets of `X` is a *`cs*`-network* (Gao) if every sequence converging to
`x ∈ U` open has a subsequence (with `x`) contained in some `A ∈ P` with `A ⊆ U`. -/
abbrev IsCsStarNetwork {X : Type} [TopologicalSpace X] (P : Set (Set X)) : Prop :=
  ∀ (s : ℕ → X) (x : X) (U : Set X), Tendsto s atTop (𝓝 x) → IsOpen U → x ∈ U →
    ∃ (A : Set X) (φ : ℕ → ℕ), A ∈ P ∧ StrictMono φ ∧
      x ∈ A ∧ (∀ n, s (φ n) ∈ A) ∧ A ⊆ U

/-- A space `X` is *semi-stratifiable* (Creede) if open sets admit a monotone `F_σ` operator. -/
abbrev IsSemiStratifiable (X : Type) [TopologicalSpace X] : Prop :=
  ∃ F : ℕ → Set X → Set X,
    (∀ n U, IsOpen U → IsClosed (F n U)) ∧
    (∀ U, IsOpen U → ⋃ n, F n U = U) ∧
    ∀ n U V, IsOpen U → IsOpen V → U ⊆ V → F n U ⊆ F n V

/-- A family `P` of subsets of `X` is *hereditarily closure-preserving* (Lašnev). -/
abbrev IsHereditarilyClosurePreserving {X : Type} [TopologicalSpace X]
    (P : Set (Set X)) : Prop :=
  ∀ H : P → Set X, (∀ A : P, H A ⊆ A.val) →
    IsClosurePreserving (fun A : P => H A)

/-- A family `P` is a *quasi-`(mod k)`-network* (resp. `(mod k)`-network) for `X` if witnessed by
a closed cover `𝒦` of countably compact (resp. compact) sets. -/
abbrev IsQuasiModKNetwork {X : Type} [TopologicalSpace X] (P : Set (Set X)) : Prop :=
  ∃ 𝒦 : Set (Set X), (⋃₀ 𝒦 = univ) ∧
    (∀ K ∈ 𝒦, IsClosed K ∧ CountablyCompactSpace ↥K) ∧
    ∀ K ∈ 𝒦, ∀ U : Set X, IsOpen U → K ⊆ U → ∃ A ∈ P, K ⊆ A ∧ A ⊆ U

/-- A family `P` is a *`(mod k)`-network* (Nagami). -/
abbrev IsModKNetwork {X : Type} [TopologicalSpace X] (P : Set (Set X)) : Prop :=
  ∃ 𝒦 : Set (Set X), (⋃₀ 𝒦 = univ) ∧
    (∀ K ∈ 𝒦, IsClosed K ∧ IsCompact K) ∧
    ∀ K ∈ 𝒦, ∀ U : Set X, IsOpen U → K ⊆ U → ∃ A ∈ P, K ⊆ A ∧ A ⊆ U

/-- A *Nagami `Σ`-space*: has a `σ`-locally-finite closed quasi-`(mod k)`-network. -/
abbrev IsNagamiSigmaSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ P : ℕ → Set (Set X),
    (∀ n, (∀ A ∈ P n, IsClosed A) ∧ LocallyFinite (fun A : P n => A.val)) ∧
    IsQuasiModKNetwork (⋃ n, P n)

/-- A *strong `Σ`-space*: has a `σ`-locally-finite closed `(mod k)`-network. -/
abbrev IsStrongNagamiSigmaSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ P : ℕ → Set (Set X),
    (∀ n, (∀ A ∈ P n, IsClosed A) ∧ LocallyFinite (fun A : P n => A.val)) ∧
    IsModKNetwork (⋃ n, P n)

/-- A *`Σ*`-space* (Okuyama): has a `σ`-HCP closed quasi-`(mod k)`-network. -/
abbrev IsNagamiSigmaStarSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ P : ℕ → Set (Set X),
    (∀ n, (∀ A ∈ P n, IsClosed A) ∧ IsHereditarilyClosurePreserving (P n)) ∧
    IsQuasiModKNetwork (⋃ n, P n)

/-- A *strong `Σ*`-space*: has a `σ`-HCP closed `(mod k)`-network. -/
abbrev IsStrongNagamiSigmaStarSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ P : ℕ → Set (Set X),
    (∀ n, (∀ A ∈ P n, IsClosed A) ∧ IsHereditarilyClosurePreserving (P n)) ∧
    IsModKNetwork (⋃ n, P n)

/-- A family `P` of subsets of `X` is *CF* (Mizokami) if `{A ∩ K | A ∈ P}` is finite for every
compact `K ⊆ X`. -/
abbrev IsCfFamily {X : Type} [TopologicalSpace X] (P : Set (Set X)) : Prop :=
  ∀ K : Set X, IsCompact K → {S : Set X | ∃ A ∈ P, S = A ∩ K}.Finite

/-- A family `P` is a *quasi-base* (Ceder) if every neighborhood `U` of `x` contains some `A ∈ P`
with `x ∈ interior A`. -/
abbrev IsQuasiBase {X : Type} [TopologicalSpace X] (P : Set (Set X)) : Prop :=
  ∀ (x : X) (U : Set X), IsOpen U → x ∈ U → ∃ A ∈ P, x ∈ interior A ∧ A ⊆ U

/-- Realizability of a cardinal sequence `s : Set.Iio δ → Cardinal.{0}` by a locally compact
scattered Hausdorff space `X` of Cantor–Bendixson height `δ` (with infinite levels below `δ`). -/
abbrev IsLcsRealizableSeq (δ : Ordinal.{0}) (s : Set.Iio δ → Cardinal.{0}) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
    (iteratedDerivedSet (univ : Set X) δ).Finite ∧
    ∀ β : Set.Iio δ,
      #((iteratedDerivedSet (univ : Set X) β.val \
        iteratedDerivedSet (univ : Set X) (β.val + 1) : Set X)) = s β

/-- Soukup's GCH candidate class `D_κ(δ)` for an uncountable regular cardinal `κ` and ordinal
`δ < κ⁺⁺`: sequences `s : δ → {κ, κ⁺}` with `s 0 = κ` whose `κ`-level set is `<κ`-closed and
successor-closed in `δ`. -/
abbrev IsSoukupDClassSeq (κ : Cardinal.{0}) (δ : Ordinal.{0})
    (s : Set.Iio δ → Cardinal.{0}) : Prop :=
  (∀ h0 : (0 : Ordinal.{0}) < δ, s ⟨0, h0⟩ = κ) ∧
  (∀ β : Set.Iio δ, s β = κ ∨ s β = Order.succ κ) ∧
  (∀ (β : Set.Iio δ) (hsucc : β.val + 1 < δ), s β = κ → s ⟨β.val + 1, hsucc⟩ = κ) ∧
  ∀ (μ : Cardinal.{0}), ℵ₀ ≤ μ → μ < κ →
    ∀ (f : Set.Iio (Cardinal.ord μ) → Set.Iio δ),
      StrictMono (fun i => (f i).val) → (∀ i, s (f i) = κ) →
      ∀ (γ : Set.Iio δ), (∀ i, (f i).val < γ.val) →
        (∀ α < γ.val, ∃ i, α < (f i).val) → s γ = κ

/-! ## Chapter 57: Chatyrko — Classical Dimension Theory -/

/-- Arbitrarily large gap between `ind` and `dim` for cosmic spaces [pearl-2007-open-problems-ii,
Ch. 57, Question 1, p. 626; Type A (ZFC)]. For every `n ≥ 2`, does there exist a cosmic space `X`
with `dim(X) = 1` and `ind(X) ≥ n`? -/
def ChatyrkoCosmicUnboundedIndDimGap : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsCosmicSpace X ∧ CoveringDimLe 1 X ∧ ¬ CoveringDimLe 0 X ∧
      ¬ SmallInductiveDimLe (n - 1) X

/-- Coincidence of `dim`, `ind`, and `Ind` for quotient images of separable metrizable spaces
[pearl-2007-open-problems-ii, Ch. 57, Question 2, p. 626; Type A (ZFC)]. Do `dim`, `ind`, and
`Ind` coincide for every regular `T₁` quotient image of a separable metrizable space? -/
def ChatyrkoQuotientSeparableMetricUid : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    SeparableSpace X → MetrizableSpace X → RegularSpace Y → T1Space Y →
    ∀ q : X → Y, Topology.IsQuotientMap q →
      (∀ n : ℕ, CozeroCoveringDimLe n Y ↔ SmallInductiveDimLe n Y) ∧
      (∀ n : ℕ, SmallInductiveDimLe n Y ↔ LargeInductiveDimLe n Y)

/-- Brouwer `Dimensionsgrad` of snake-like compacta [pearl-2007-open-problems-ii, Ch. 57,
Question 6, p. 627; Type A (ZFC)]. Does `Dg(X) = 1` hold for every nondegenerate snake-like
(chainable) compact Hausdorff space `X`? -/
def ChatyrkoSnakeLikeCompactBrouwerDgOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsContinuum X →
    (∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
      ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
        (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
        ∀ i j : Fin m, (U i ∩ U j).Nonempty ↔ i.val ≤ j.val + 1 ∧ j.val ≤ i.val + 1) →
    BrouwerDgLe 1 X ∧ ¬ BrouwerDgLe 0 X

/-- Compact Hausdorff space with `ind(X) < Dg(X)` [pearl-2007-open-problems-ii, Ch. 57, p. 628;
Type A (ZFC)]. Does there exist a compact Hausdorff space `X` with `ind(X) < Dg(X)`? -/
def ChatyrkoCompactSmallIndLtBrouwerDg : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    CompactSpace X ∧ T2Space X ∧ SmallInductiveDimLe n X ∧ ¬ BrouwerDgLe n X

/-- Compact Hausdorff space where `dim`, `Dg`, `ind`, and `Ind` are all distinct
[pearl-2007-open-problems-ii, Ch. 57, p. 628; Type A (ZFC)]. Does there exist a compact Hausdorff
space `X` with `dim(X) < Dg(X) < ind(X) < Ind(X)` (all finite)? -/
def ChatyrkoCompactAllFourDimensionsDistinct : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (a b c d : ℕ),
    CompactSpace X ∧ T2Space X ∧ a < b ∧ b < c ∧ c < d ∧
    CoveringDimLe a X ∧ ¬ BrouwerDgLe a X ∧
    BrouwerDgLe b X ∧ ¬ SmallInductiveDimLe b X ∧
    SmallInductiveDimLe c X ∧ ¬ LargeInductiveDimLe c X ∧
    LargeInductiveDimLe d X

/-- ZFC normal `n`-manifold with `dim(M) ≠ n` [pearl-2007-open-problems-ii, Ch. 57, Question 7,
p. 628; Type A (ZFC)]. Does there exist in ZFC a normal `n`-manifold `M` (`n ≥ 1`) whose covering
dimension strictly exceeds `n`? -/
def ChatyrkoZfcNormalManifoldDimExceedsN : Prop :=
  ∃ (n : ℕ) (M : Type) (_ : TopologicalSpace M),
    1 ≤ n ∧ IsTopManifold n M ∧ NormalSpace M ∧ ¬ CoveringDimLe n M

/-- Normal 2-manifold with `Ind(M) > 2` [pearl-2007-open-problems-ii, Ch. 57, Question 7 remark,
p. 628; Type A (ZFC)]. Does there exist a normal 2-manifold `M` with `Ind(M) > 2`? -/
def ChatyrkoNormalTwoManifoldLargeIndGtTwo : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M),
    IsTopManifold 2 M ∧ NormalSpace M ∧ ¬ LargeInductiveDimLe 2 M

/-- Normal 3-manifold with `dim(M) > 3` [pearl-2007-open-problems-ii, Ch. 57, Question 7 remark,
p. 628; Type A (ZFC)]. Does there exist a normal 3-manifold `M` with `dim(M) > 3`? -/
def ChatyrkoNormalThreeManifoldDimGtThree : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M),
    IsTopManifold 3 M ∧ NormalSpace M ∧ ¬ CoveringDimLe 3 M

/-- Normal `n`-manifold with `dim(M) = Ind(M) > n` [pearl-2007-open-problems-ii, Ch. 57,
Question 7 remark, p. 628; Type A (ZFC)]. For every `n ≥ 1`, does there exist a normal `n`-manifold
`M` with finite `dim(M) = Ind(M) > n`? -/
def ChatyrkoNormalManifoldEqualDimLargeIndGtN : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ∃ (M : Type) (_ : TopologicalSpace M) (k : ℕ),
      IsTopManifold n M ∧ NormalSpace M ∧ n < k ∧
      CoveringDimLe k M ∧ ¬ CoveringDimLe (k - 1) M ∧
      LargeInductiveDimLe k M ∧ ¬ LargeInductiveDimLe (k - 1) M

/-- Finite sum theorem threshold for `ind` [pearl-2007-open-problems-ii, Ch. 57, Question 9,
p. 628; Type A (ZFC)]. For every integer `m ≥ 2`, does there exist a regular `T₁` space `X` where
the finite closed sum theorem for `ind` holds up to dimension `m - 1` and fails at `m`? -/
def ChatyrkoFiniteSumTheoremThresholdSmallInd : Prop :=
  ∀ m : ℕ, 2 ≤ m →
    ∃ (X : Type) (_ : TopologicalSpace X), RegularSpace X ∧ T1Space X ∧
      (∀ k < m, ∀ A B : Set X, IsClosed A → IsClosed B →
        SmallInductiveDimLe k ↥A → SmallInductiveDimLe k ↥B →
        SmallInductiveDimLe k ↥(A ∪ B)) ∧
      ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧
        SmallInductiveDimLe m ↥A ∧ SmallInductiveDimLe m ↥B ∧
        ¬ SmallInductiveDimLe m ↥(A ∪ B)

/-- Finite sum theorem threshold for `Ind` [pearl-2007-open-problems-ii, Ch. 57, Question 9,
p. 628; Type A (ZFC)]. For every integer `m ≥ 2`, does there exist a normal `T₁` space `X` where
the finite closed sum theorem for `Ind` holds up to dimension `m - 1` and fails at `m`? -/
def ChatyrkoFiniteSumTheoremThresholdLargeInd : Prop :=
  ∀ m : ℕ, 2 ≤ m →
    ∃ (X : Type) (_ : TopologicalSpace X), NormalSpace X ∧ T1Space X ∧
      (∀ k < m, ∀ A B : Set X, IsClosed A → IsClosed B →
        LargeInductiveDimLe k ↥A → LargeInductiveDimLe k ↥B →
        LargeInductiveDimLe k ↥(A ∪ B)) ∧
      ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧
        LargeInductiveDimLe m ↥A ∧ LargeInductiveDimLe m ↥B ∧
        ¬ LargeInductiveDimLe m ↥(A ∪ B)

/-- Normal union of two `Ind = 0` subspaces with `ind = 2` [pearl-2007-open-problems-ii, Ch. 57,
Question 10, p. 629; Type A (ZFC)]. Does there exist a normal `T₁` space `X = A ∪ B` with
`Ind(A) = Ind(B) = 0` and `ind(X) = 2`? -/
def ChatyrkoNormalUnionTwoZeroDimSmallIndTwo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (A B : Set X),
    NormalSpace X ∧ T1Space X ∧ A ∪ B = univ ∧
    LargeInductiveDimLe 0 ↥A ∧ LargeInductiveDimLe 0 ↥B ∧
    SmallInductiveDimLe 2 X ∧ ¬ SmallInductiveDimLe 1 X

/-- Hereditarily normal finite-dimensional space not countable-dimensional in ZFC
[pearl-2007-open-problems-ii, Ch. 57, Question 12, p. 630; Type A (ZFC)]. Does there exist in ZFC
a completely normal `T₁` space `X` with finite covering dimension `dim(X) < ∞` that is not a
countable union of subspaces with `ind = 0`? -/
def ChatyrkoHereditarilyNormalFiniteDimNotCountableDimZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (d : ℕ),
    CompletelyNormalSpace X ∧ T1Space X ∧ CoveringDimLe d X ∧
    ¬ IsCountableDimensional X

/-- Hereditarily normal space not a union of `dim(X) + 1` zero-dimensional subspaces in ZFC
[pearl-2007-open-problems-ii, Ch. 57, Question 12, p. 630; Type A (ZFC)]. Does there exist in ZFC
a completely normal `T₁` space `X` with `1 ≤ dim(X) = d < ∞` that cannot be covered by `d + 1`
subspaces of covering dimension `0`? -/
def ChatyrkoHereditarilyNormalFiniteDimNotDimPlusOneZeroDim : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (d : ℕ),
    CompletelyNormalSpace X ∧ T1Space X ∧ 1 ≤ d ∧
    CoveringDimLe d X ∧ ¬ CoveringDimLe (d - 1) X ∧
    ∀ S : Fin (d + 1) → Set X, (⋃ i, S i = univ) → ∃ i, ¬ CoveringDimLe 0 ↥(S i)

/-- Compact product with `ind(X) = ind(Y) = 2` and `ind(X × Y) = 6` [pearl-2007-open-problems-ii,
Ch. 57, Question 13, p. 630; Type A (ZFC)]. Do there exist compact Hausdorff spaces `X` and `Y`
with `ind(X) = ind(Y) = 2` and `ind(X × Y) = 6`? -/
def ChatyrkoCompactProductSmallIndTwoGivesSix : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    CompactSpace X ∧ T2Space X ∧ CompactSpace Y ∧ T2Space Y ∧
    SmallInductiveDimLe 2 X ∧ ¬ SmallInductiveDimLe 1 X ∧
    SmallInductiveDimLe 2 Y ∧ ¬ SmallInductiveDimLe 1 Y ∧
    SmallInductiveDimLe 6 (X × Y) ∧ ¬ SmallInductiveDimLe 5 (X × Y)

/-- Finite `Ind` of normal piecewise rectangular products [pearl-2007-open-problems-ii, Ch. 57,
Question 15, p. 630; Type A (ZFC)]. If `X × Y` is normal and piecewise rectangular and both `X`
and `Y` have finite `Ind`, must `Ind(X × Y)` be finite? -/
def ChatyrkoPiecewiseRectangularNormalProductFiniteLargeInd : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → NormalSpace (X × Y) → IsPiecewiseRectangular X Y →
    (∃ m : ℕ, LargeInductiveDimLe m X) → (∃ n : ℕ, LargeInductiveDimLe n Y) →
    ∃ k : ℕ, LargeInductiveDimLe k (X × Y)

/-- Complete separable metrizable group with `dim(G) = n` and `dim(G^ω) = d` (Hattori–Kulesza)
[pearl-2007-open-problems-ii, Ch. 57, p. 631; Type A (ZFC)]. For all `1 ≤ n < d`, does there
exist a completely metrizable separable topological group `G` with `dim(G) = n` and
`dim(G^ℕ) = d`? -/
def ChatyrkoCompleteSeparableMetricGroupPowerDimJump : Prop :=
  ∀ n d : ℕ, 1 ≤ n → n < d →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ SeparableSpace G ∧ IsCompletelyMetrizableSpace G ∧
      CoveringDimLe n G ∧ ¬ CoveringDimLe (n - 1) G ∧
      CoveringDimLe d (ℕ → G) ∧ ¬ CoveringDimLe (d - 1) (ℕ → G)

/-- Compact metrizable spaces with `trind(X) = trInd(X) = α` for every countable ordinal `α`
[pearl-2007-open-problems-ii, Ch. 57, Question 19, p. 632; Type A (ZFC)]. For every countable
ordinal `α < ω₁`, does there exist a compact metrizable space `X` with `trind(X) = trInd(X) = α`?
-/
def ChatyrkoCompactMetricEqualTransfiniteInd : Prop :=
  ∀ α : Ordinal.{0}, α < (Ordinal.omega 1 : Ordinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ MetrizableSpace X ∧
      TransfiniteSmallIndLe α X ∧ (∀ β < α, ¬ TransfiniteSmallIndLe β X) ∧
      TransfiniteLargeIndLe α X ∧ (∀ β < α, ¬ TransfiniteLargeIndLe β X)

/-- Universal compactum for successor transfinite `trInd ≤ α` (Olszewski)
[pearl-2007-open-problems-ii, Ch. 57, p. 632; Type A (ZFC)]. For every infinite successor
countable ordinal `α + 1 < ω₁`, does there exist a universal compact metrizable space of
`trInd ≤ α + 1`? -/
def ChatyrkoUniversalCompactMetricTransfiniteLargeIndSuccessor : Prop :=
  ∀ α : Ordinal.{0}, (Ordinal.omega0 : Ordinal.{0}) ≤ α →
    α + 1 < (Ordinal.omega 1 : Ordinal.{0}) →
    ∃ (U : Type) (_ : TopologicalSpace U),
      CompactSpace U ∧ MetrizableSpace U ∧ TransfiniteLargeIndLe (α + 1) U ∧
      ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
        TransfiniteLargeIndLe (α + 1) X → ∃ e : X → U, IsEmbedding e

/-- Universal compactum for successor transfinite `trind ≤ α` (Olszewski)
[pearl-2007-open-problems-ii, Ch. 57, p. 632; Type A (ZFC)]. For every infinite successor
countable ordinal `α + 1 < ω₁`, does there exist a universal compact metrizable space of
`trind ≤ α + 1`? -/
def ChatyrkoUniversalCompactMetricTransfiniteSmallIndSuccessor : Prop :=
  ∀ α : Ordinal.{0}, (Ordinal.omega0 : Ordinal.{0}) ≤ α →
    α + 1 < (Ordinal.omega 1 : Ordinal.{0}) →
    ∃ (U : Type) (_ : TopologicalSpace U),
      CompactSpace U ∧ MetrizableSpace U ∧ TransfiniteSmallIndLe (α + 1) U ∧
      ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
        TransfiniteSmallIndLe (α + 1) X → ∃ e : X → U, IsEmbedding e

/-- Infinite-dimensional hereditarily indecomposable continuum with `dim(B_∞(X)) = n`
[pearl-2007-open-problems-ii, Ch. 57, Question 21, p. 633; Type A (ZFC)]. For every `n ≥ 2`, does
there exist an infinite-dimensional hereditarily indecomposable metric continuum `X` whose set
`B_∞(X)` of points lying in no nondegenerate finite-dimensional subcontinuum has covering dimension
`n`? -/
def ChatyrkoInfiniteDimHiContinuumBInftyDimN : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsMetricContinuum X ∧ IsHereditarilyIndecomposable X ∧
      (∀ d : ℕ, ¬ CoveringDimLe d X) ∧
      let BInf : Set X := {x : X | ∀ K : Set X, x ∈ K → IsCompact K → IsConnected K →
        K.Nontrivial → ∀ d : ℕ, ¬ CoveringDimLe d ↥K}
      CoveringDimLe n ↥BInf ∧ ¬ CoveringDimLe (n - 1) ↥BInf

/-- Separable metrizable space with `cmp(X) = Cmp(X) = 1` and `def(X) = n`
[pearl-2007-open-problems-ii, Ch. 57, Question 24, p. 634; Type A (ZFC)]. For every `n ≥ 3`, does
there exist a separable metrizable space `X` with `cmp(X) = Cmp(X) = 1` and `def(X) = n`? -/
def ChatyrkoCompactnessDegreeOneDeficiencyN : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      SeparableSpace X ∧ MetrizableSpace X ∧
      SmallCompactnessDegLe 1 X ∧ ¬ SmallCompactnessDegLe 0 X ∧
      LargeCompactnessDegLe 1 X ∧ ¬ LargeCompactnessDegLe 0 X ∧
      CompactnessDeficiencyLe n X ∧ ¬ CompactnessDeficiencyLe (n - 1) X

/-! ## Chapter 58: Fedorchuk — Weakly Infinite-Dimensional Spaces -/

/-- Separating `∞-C` from `lf-C` [pearl-2007-open-problems-ii, Ch. 58, Question 1, p. 638;
Type A (ZFC)]. Does there exist a normal `T₁` `∞-C`-space that is not an `lf-C`-space? -/
def FedorchukInftyCNotLfC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsInftyCSpace X ∧ ¬ IsLfCSpace X

/-- Equality `(m + 1)-C = m-C` for compact metrizable spaces [pearl-2007-open-problems-ii,
Ch. 58, Question 2, p. 638; Type A (ZFC)]. For every `m ≥ 2`, does every compact metrizable
`m-C`-space belong to `(m + 1)-C`? -/
def FedorchukCompactMetricMCStability : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsMCSpace m X → IsMCSpace (m + 1) X

/-- Equality `C = ω-C` for compact metrizable spaces [pearl-2007-open-problems-ii, Ch. 58,
Question 3, p. 638; Type A (ZFC)]. Must every compact metrizable space that is `m-C` for all
`m ≥ 2` be a `C`-space? -/
def FedorchukCompactMetricCEqOmegaC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    (∀ m : ℕ, 2 ≤ m → IsMCSpace m X) → IsCSpace X

/-- Paracompact `w-C`-spaces are `C`-spaces [pearl-2007-open-problems-ii, Ch. 58, Question 4,
p. 638; Type A (ZFC)]. Is every paracompact Hausdorff `w-C`-space a `C`-space? -/
def FedorchukParacompactWeakCIsC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], ParacompactSpace X → T2Space X →
    IsWeakCSpace X → IsCSpace X

/-- Compact metrizable `w-C`-spaces are `C`-spaces [pearl-2007-open-problems-ii, Ch. 58,
Question 4 remark, p. 638; Type A (ZFC)]. Is every compact metrizable `w-C`-space a `C`-space? -/
def FedorchukCompactMetricWeakCIsC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    IsWeakCSpace X → IsCSpace X

/-- Compact metrizable `w-m-C`-spaces are `m-C`-spaces [pearl-2007-open-problems-ii, Ch. 58,
Question 5, p. 638; Type A (ZFC)]. For every `m ≥ 2`, is every compact metrizable `w-m-C`-space
an `m-C`-space? -/
def FedorchukCompactMetricWeakMCIsMC : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsWeakMCSpace m X → IsMCSpace m X

/-- Equality `w-(m + 1)-C = w-m-C` for compact metrizable spaces [pearl-2007-open-problems-ii,
Ch. 58, Question 6, p. 638; Type A (ZFC)]. For every `m ≥ 2`, does every compact metrizable
`w-m-C`-space belong to `w-(m + 1)-C`? -/
def FedorchukCompactMetricWeakMCStability : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsWeakMCSpace m X → IsWeakMCSpace (m + 1) X

/-- Equality `ω-C = w-ω-C` for compact metrizable spaces [pearl-2007-open-problems-ii, Ch. 58,
Question 7, p. 639; Type A (ZFC)]. If a compact metrizable space is `w-m-C` for every `m ≥ 2`,
must it be `m-C` for every `m ≥ 2`? -/
def FedorchukCompactMetricOmegaCEqWeakOmegaC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    (∀ m : ℕ, 2 ≤ m → IsWeakMCSpace m X) → ∀ m : ℕ, 2 ≤ m → IsMCSpace m X

/-- Closed subspaces of `lf-C`-spaces [pearl-2007-open-problems-ii, Ch. 58, Question 8, p. 639;
Type A (ZFC)]. Is every closed subspace of an `lf-C`-space again an `lf-C`-space? -/
def FedorchukClosedSubspaceOfLfC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsLfCSpace X →
    ∀ F : Set X, IsClosed F → IsLfCSpace ↥F

/-- `G_δ`-hereditary `w-m-C`-spaces [pearl-2007-open-problems-ii, Ch. 58, Question 9, p. 639;
Type A (ZFC)]. If `X` is hereditarily normal `T₁` and every `G_δ`-subset of `X` is a `w-m-C`-space
(`m ≥ 2`), must every subset of `X` be a `w-m-C`-space? -/
def FedorchukGDeltaHereditaryWeakMC : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X],
    CompletelyNormalSpace X → T1Space X →
    (∀ G : Set X, IsGδ G → IsWeakMCSpace m ↥G) →
    ∀ S : Set X, IsWeakMCSpace m ↥S

/-- Metacompact finite-dimensional spaces as `C`-spaces [pearl-2007-open-problems-ii, Ch. 58,
Question 10, p. 639; Type A (ZFC)]. Is every weakly paracompact (metacompact) normal `T₁` space
of finite covering dimension a `C`-space? -/
def FedorchukMetacompactFiniteDimIsC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X → MetacompactSpace X →
    (∃ d : ℕ, CoveringDimLe d X) → IsCSpace X

/-- Collectionwise normal finite-dimensional spaces as `w-C`-spaces [pearl-2007-open-problems-ii,
Ch. 58, Question 11, p. 639; Type A (ZFC)]. Is every collectionwise normal `T₁` space of finite
covering dimension a `w-C`-space? -/
def FedorchukCollectionwiseNormalFiniteDimIsWeakC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsCollectionwiseNormal X → T1Space X →
    (∃ d : ℕ, CoveringDimLe d X) → IsWeakCSpace X

/-- Paracompact spaces with defined transfinite `ind` are weakly infinite-dimensional
[pearl-2007-open-problems-ii, Ch. 58, Question 12(a), p. 639; Type A (ZFC)]. If a paracompact
Hausdorff space `X` has defined transfinite small inductive dimension, must `X` be weakly
infinite-dimensional? -/
def FedorchukParacompactTransfiniteIndIsWid : Prop :=
  ∀ (X : Type) [TopologicalSpace X], ParacompactSpace X → T2Space X →
    (∃ α : Ordinal.{0}, TransfiniteSmallIndLe α X) → IsWeaklyInfiniteDimensional X

/-- Paracompact spaces with defined transfinite `ind` are `C`-spaces
[pearl-2007-open-problems-ii, Ch. 58, Question 12(b), p. 639; Type A (ZFC)]. If a paracompact
Hausdorff space `X` has defined transfinite small inductive dimension, must `X` be a `C`-space? -/
def FedorchukParacompactTransfiniteIndIsC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], ParacompactSpace X → T2Space X →
    (∃ α : Ordinal.{0}, TransfiniteSmallIndLe α X) → IsCSpace X

/-- Closed `m-C`-maps onto `w-C`-spaces [pearl-2007-open-problems-ii, Ch. 58, Question 15(a),
p. 640; Type A (ZFC)]. If `X` is countably paracompact normal `T₁` and admits a closed continuous
surjection onto a `w-C`-space with `m-C` fibers, must `X` be an `m-C`-space? -/
def FedorchukClosedMCMapOntoWeakC : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    NormalSpace X → T1Space X → CountablyParacompactSpace X → IsWeakCSpace Y →
    ∀ f : X → Y, Continuous f → IsClosedMap f → Surjective f →
      (∀ y : Y, IsMCSpace m ↥(f ⁻¹' {y})) → IsMCSpace m X

/-- Closed `w-m-C`-maps onto `w-C`-spaces [pearl-2007-open-problems-ii, Ch. 58, Question 15(b),
p. 640; Type A (ZFC)]. If `X` is countably paracompact normal `T₁` and admits a closed continuous
surjection onto a `w-C`-space with `w-m-C` fibers, must `X` be a `w-m-C`-space? -/
def FedorchukClosedWeakMCMapOntoWeakC : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    NormalSpace X → T1Space X → CountablyParacompactSpace X → IsWeakCSpace Y →
    ∀ f : X → Y, Continuous f → IsClosedMap f → Surjective f →
      (∀ y : Y, IsWeakMCSpace m ↥(f ⁻¹' {y})) → IsWeakMCSpace m X

/-- Products of compact metrizable `m-C`-spaces for `m ≥ 3` [pearl-2007-open-problems-ii, Ch. 58,
Question 16(1), p. 640; Type A (ZFC)]. For every `m ≥ 3`, is the product of two compact metrizable
`m-C`-spaces an `m-C`-space? -/
def FedorchukProductMCCompacta : Prop :=
  ∀ (m : ℕ), 3 ≤ m → ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    IsMCSpace m X → IsMCSpace m Y → IsMCSpace m (X × Y)

/-- Products of compact metrizable `w-m-C`-spaces [pearl-2007-open-problems-ii, Ch. 58,
Question 16(2), p. 640; Type A (ZFC)]. For every `m ≥ 3`, is the product of two compact metrizable
`w-m-C`-spaces a `w-m-C`-space? -/
def FedorchukProductWeakMCCompacta : Prop :=
  ∀ (m : ℕ), 3 ≤ m → ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    IsWeakMCSpace m X → IsWeakMCSpace m Y → IsWeakMCSpace m (X × Y)

/-- Products of compact metrizable `w-C`-spaces [pearl-2007-open-problems-ii, Ch. 58,
Question 16(3), p. 640; Type A (ZFC)]. Is the product of two compact metrizable `w-C`-spaces a
`w-C`-space? -/
def FedorchukProductWeakCCompacta : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    IsWeakCSpace X → IsWeakCSpace Y → IsWeakCSpace (X × Y)

/-- Light maps onto compact metrizable `m-C`-spaces (`m ≥ 3`) [pearl-2007-open-problems-ii,
Ch. 58, Question 17(1), p. 640; Type A (ZFC)]. If `f : X → Y` is a light continuous surjection
between compact metrizable spaces and `Y` is `m-C` (`m ≥ 3`), must `X` be `m-C`? -/
def FedorchukLightMapOntoMCCompacta : Prop :=
  ∀ (m : ℕ), 3 ≤ m → ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    ∀ f : X → Y, IsLightMap f → Surjective f → IsMCSpace m Y → IsMCSpace m X

/-- Light maps onto compact metrizable `w-m-C`-spaces [pearl-2007-open-problems-ii, Ch. 58,
Question 17(2), p. 640; Type A (ZFC)]. If `f : X → Y` is a light continuous surjection between
compact metrizable spaces and `Y` is `w-m-C` (`m ≥ 3`), must `X` be `w-m-C`? -/
def FedorchukLightMapOntoWeakMCCompacta : Prop :=
  ∀ (m : ℕ), 3 ≤ m → ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    ∀ f : X → Y, IsLightMap f → Surjective f → IsWeakMCSpace m Y → IsWeakMCSpace m X

/-- Light maps onto compact metrizable `w-C`-spaces [pearl-2007-open-problems-ii, Ch. 58,
Question 17(3), p. 640; Type A (ZFC)]. If `f : X → Y` is a light continuous surjection between
compact metrizable spaces and `Y` is `w-C`, must `X` be `w-C`? -/
def FedorchukLightMapOntoWeakCCompacta : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    ∀ f : X → Y, IsLightMap f → Surjective f → IsWeakCSpace Y → IsWeakCSpace X

/-- Products of compact metrizable hereditarily non-`C`-spaces [pearl-2007-open-problems-ii,
Ch. 58, Question 18(1), p. 640–641; Type A (ZFC)]. If `X` and `Y` are compact metrizable
hereditarily non-`C`-spaces, must `X × Y` be hereditarily non-`C`? -/
def FedorchukHereditarilyNonCProduct : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    (¬ IsCSpace X ∧ ∀ F : Set X, IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ IsCSpace ↥F) →
    (¬ IsCSpace Y ∧ ∀ F : Set Y, IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ IsCSpace ↥F) →
    ¬ IsCSpace (X × Y) ∧
      ∀ F : Set (X × Y), IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ IsCSpace ↥F

/-- Squares of compact metrizable strongly hereditarily non-`C`-spaces
[pearl-2007-open-problems-ii, Ch. 58, Question 18(4), p. 641; Type A (ZFC)]. If every subspace of
a compact metrizable non-`C`-space `X` is either zero-dimensional or non-`C`, must `X × X` also
have this property? -/
def FedorchukStronglyHereditarilyNonCSquare : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    (¬ IsCSpace X ∧ ∀ S : Set X, CoveringDimLe 0 ↥S ∨ ¬ IsCSpace ↥S) →
    ¬ IsCSpace (X × X) ∧ ∀ S : Set (X × X), CoveringDimLe 0 ↥S ∨ ¬ IsCSpace ↥S

/-- Products of compact metrizable hereditarily strongly infinite-dimensional spaces
[pearl-2007-open-problems-ii, Ch. 58, Question 18(1), p. 640–641; Type A (ZFC)]. If `X` and `Y`
are compact metrizable spaces every closed subspace of which is either zero-dimensional or
strongly infinite-dimensional, must `X × Y` have the same property? -/
def FedorchukHereditarilyNonWidProduct : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    (¬ IsWeaklyInfiniteDimensional X ∧
      ∀ F : Set X, IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ IsWeaklyInfiniteDimensional ↥F) →
    (¬ IsWeaklyInfiniteDimensional Y ∧
      ∀ F : Set Y, IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ IsWeaklyInfiniteDimensional ↥F) →
    ¬ IsWeaklyInfiniteDimensional (X × Y) ∧
      ∀ F : Set (X × Y), IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ IsWeaklyInfiniteDimensional ↥F

/-- Hereditarily non-`C` implies strongly hereditarily non-`C` for compacta
[pearl-2007-open-problems-ii, Ch. 58, Question 19, p. 641; Type A (ZFC)]. If a compact metrizable
non-`C`-space has every closed subspace either zero-dimensional or non-`C`, must every arbitrary
subspace be either zero-dimensional or non-`C`? -/
def FedorchukCompactHereditarilyNonCIsStrongly : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    (¬ IsCSpace X ∧ ∀ F : Set X, IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ IsCSpace ↥F) →
    ∀ S : Set X, CoveringDimLe 0 ↥S ∨ ¬ IsCSpace ↥S

/-- Hereditarily strongly infinite-dimensional implies strongly hereditarily so for compacta
[pearl-2007-open-problems-ii, Ch. 58, Question 19, p. 641; Type A (ZFC)]. If a compact metrizable
space has every closed subspace either zero-dimensional or strongly infinite-dimensional, must
every arbitrary subspace be either zero-dimensional or strongly infinite-dimensional? -/
def FedorchukCompactHereditarilyNonWidIsStrongly : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    (¬ IsWeaklyInfiniteDimensional X ∧
      ∀ F : Set X, IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ IsWeaklyInfiniteDimensional ↥F) →
    ∀ S : Set X, CoveringDimLe 0 ↥S ∨ ¬ IsWeaklyInfiniteDimensional ↥S

/-- Products of compact metrizable hereditarily non-1-dimensional spaces
[pearl-2007-open-problems-ii, Ch. 58, Question 20(1), p. 641; Type A (ZFC)]. If `X` and `Y` are
compact metrizable spaces of dimension at least 2 containing no 1-dimensional closed subsets, must
`X × Y` contain no 1-dimensional closed subsets? -/
def FedorchukHereditarilyNonOneDimProduct : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    (¬ CoveringDimLe 1 X ∧ ∀ F : Set X, IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ CoveringDimLe 1 ↥F) →
    (¬ CoveringDimLe 1 Y ∧ ∀ F : Set Y, IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ CoveringDimLe 1 ↥F) →
    ∀ F : Set (X × Y), IsClosed F → CoveringDimLe 0 ↥F ∨ ¬ CoveringDimLe 1 ↥F

/-- Squares of compact metrizable strongly hereditarily non-1-dimensional spaces
[pearl-2007-open-problems-ii, Ch. 58, Question 20(4), p. 641; Type A (ZFC)]. If a compact
metrizable space `X` of dimension at least 2 contains no 1-dimensional subspace at all, must
`X × X` also contain no 1-dimensional subspace? -/
def FedorchukStronglyHereditarilyNonOneDimSquare : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    (¬ CoveringDimLe 1 X ∧ ∀ S : Set X, CoveringDimLe 0 ↥S ∨ ¬ CoveringDimLe 1 ↥S) →
    ∀ S : Set (X × X), CoveringDimLe 0 ↥S ∨ ¬ CoveringDimLe 1 ↥S

/-- Coincidence `dim_m = dim_{m+1}` on compact metrizable spaces [pearl-2007-open-problems-ii,
Ch. 58, Question 23, p. 642; Type A (ZFC)]. For every `m ≥ 2` and every compact metrizable space
`X`, does `dim_m(X) = dim_{m+1}(X)`? -/
def FedorchukTransfiniteDimMStability : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X →
    ∀ α : Ordinal.{0}, TransfiniteDimMLe m α X ↔ TransfiniteDimMLe (m + 1) α X

/-- Compact metrizable space with `dim_m(X) < dim_∞(X)` for every `m ≥ 2`
[pearl-2007-open-problems-ii, Ch. 58, Question 24, p. 642; Type A (ZFC)]. Does there exist a
compact metrizable space `X` such that `dim_m(X) < dim_∞(X)` for all `m ≥ 2`? -/
def FedorchukTransfiniteDimMLtDimInfty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ MetrizableSpace X ∧
    ∀ m : ℕ, 2 ≤ m → ∃ α : Ordinal.{0},
      TransfiniteDimMLe m α X ∧ ¬ TransfiniteDimInftyLe α X

/-- Infinite-dimensional `C`-compactum without subcompacta of intermediate `dim_∞`
[pearl-2007-open-problems-ii, Ch. 58, Question 25, p. 642; Type A (ZFC)]. Does there exist an
infinite-dimensional compact metrizable `C`-space `X` containing no compact subspace `Y` with
`0 < dim_∞(Y) < dim_∞(X)`? -/
def FedorchukCCompactumNoIntermediateDimInfty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (α : Ordinal.{0}),
    CompactSpace X ∧ MetrizableSpace X ∧ IsCSpace X ∧ (∀ d : ℕ, ¬ CoveringDimLe d X) ∧
    TransfiniteDimInftyLe α X ∧ (∀ β < α, ¬ TransfiniteDimInftyLe β X) ∧
    ∀ K : Set X, IsCompact K →
      TransfiniteDimInftyLe 0 ↥K ∨ ¬ ∃ β < α, TransfiniteDimInftyLe β ↥K

/-- Coincidence `dim_{wm} = dim_{w(m+1)}` on compact metrizable spaces
[pearl-2007-open-problems-ii, Ch. 58, Question 26, p. 643; Type A (ZFC)]. For every `m ≥ 2` and
every compact metrizable space `X`, does `dim_{wm}(X) = dim_{w(m+1)}(X)`? -/
def FedorchukTransfiniteDimWmStability : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X →
    ∀ α : Ordinal.{0}, TransfiniteDimWmLe m α X ↔ TransfiniteDimWmLe (m + 1) α X

/-- Compact metrizable space with `dim_{w2}(X) < dim_{w∞}(X)` [pearl-2007-open-problems-ii,
Ch. 58, Question 27, p. 643; Type A (ZFC)]. Does there exist a compact metrizable space `X` with
`dim_{w2}(X) < dim_{w∞}(X)`? -/
def FedorchukTransfiniteDimW2LtDimWInfty : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (α : Ordinal.{0}),
    CompactSpace X ∧ MetrizableSpace X ∧
    TransfiniteDimWmLe 2 α X ∧ ¬ TransfiniteDimWInftyLe α X

/-- Compact metrizable space with `dim_{wm}(X) < dim_m(X)` [pearl-2007-open-problems-ii, Ch. 58,
Question 28, p. 643; Type A (ZFC)]. Does there exist a compact metrizable space `X` with
`dim_{wm}(X) < dim_m(X)` for some `m ≥ 3` or `dim_{w∞}(X) < dim_∞(X)`? -/
def FedorchukTransfiniteDimWmLtDimM : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (α : Ordinal.{0}),
    CompactSpace X ∧ MetrizableSpace X ∧
    ((∃ m : ℕ, 3 ≤ m ∧ TransfiniteDimWmLe m α X ∧ ¬ TransfiniteDimMLe m α X) ∨
     (TransfiniteDimWInftyLe α X ∧ ¬ TransfiniteDimInftyLe α X))

/-- Product with the unit interval for `dim_m` (Borst–Fedorchuk) [pearl-2007-open-problems-ii,
Ch. 58, Question 29(1), p. 643; Type A (ZFC)]. For every `m ≥ 2` and every nonempty compact
metrizable `m-C`-space `X`, does `dim_m(X × [0, 1]) = dim_m(X) + 1`? -/
def FedorchukTransfiniteDimMProductInterval : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    Nonempty X → CompactSpace X → MetrizableSpace X →
    TransfiniteDimMLe m α X → (∀ β < α, ¬ TransfiniteDimMLe m β X) →
    TransfiniteDimMLe m (α + 1) (X × unitInterval) ∧
      ∀ γ < α + 1, ¬ TransfiniteDimMLe m γ (X × unitInterval)

/-- Product with the unit interval for `dim_{wm}` [pearl-2007-open-problems-ii, Ch. 58,
Question 29(2), p. 643; Type A (ZFC)]. For every `m ≥ 2` and every nonempty compact metrizable
`w-m-C`-space `X`, does `dim_{wm}(X × [0, 1]) = dim_{wm}(X) + 1`? -/
def FedorchukTransfiniteDimWmProductInterval : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    Nonempty X → CompactSpace X → MetrizableSpace X →
    TransfiniteDimWmLe m α X → (∀ β < α, ¬ TransfiniteDimWmLe m β X) →
    TransfiniteDimWmLe m (α + 1) (X × unitInterval) ∧
      ∀ γ < α + 1, ¬ TransfiniteDimWmLe m γ (X × unitInterval)

/-- Inequality `dim_∞ ≤ trInd` for compact metrizable spaces [pearl-2007-open-problems-ii,
Ch. 58, Question 30, p. 643; Type A (ZFC)]. Does `dim_∞(X) ≤ trInd(X)` hold for every compact
metrizable space `X`? -/
def FedorchukTransfiniteDimInftyLeTrInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    CompactSpace X → MetrizableSpace X →
    TransfiniteLargeIndLe α X → TransfiniteDimInftyLe α X

/-- Inequality `dim_m ≤ trInd` for some `m ≥ 3` [pearl-2007-open-problems-ii, Ch. 58,
Question 31, p. 643; Type A (ZFC)]. Does there exist an integer `m ≥ 3` such that
`dim_m(X) ≤ trInd(X)` for every compact metrizable space `X`? -/
def FedorchukTransfiniteDimMLeTrInd : Prop :=
  ∃ m : ℕ, 3 ≤ m ∧ ∀ (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    CompactSpace X → MetrizableSpace X →
    TransfiniteLargeIndLe α X → TransfiniteDimMLe m α X

/-- Equality `Ind_m = Ind_{m+1}` on compact metrizable spaces [pearl-2007-open-problems-ii,
Ch. 58, Question 32, p. 644; Type A (ZFC)]. For every `m ≥ 2` and every compact metrizable space
`X`, does `Ind_m(X) = Ind_{m+1}(X)`? -/
def FedorchukTransfiniteIndMStability : Prop :=
  ∀ (m : ℕ), 2 ≤ m → ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X →
    ∀ α : Ordinal.{0}, TransfiniteIndMLe m α X ↔ TransfiniteIndMLe (m + 1) α X

/-- Equality `trInd(X) = Ind_∞(X)` on compact metrizable spaces [pearl-2007-open-problems-ii,
Ch. 58, Question 33, p. 644; Type A (ZFC)]. Does `trInd(X) = Ind_∞(X)` hold for every compact
metrizable space `X`? -/
def FedorchukTransfiniteIndEqIndInfty : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    ∀ α : Ordinal.{0}, TransfiniteLargeIndLe α X ↔ TransfiniteIndInftyLe α X

/-! ## Chapter 59: Pasynkov — Dimension Theory of Compacta -/

/-- Coincidence of dimensions for first-countable algebraically homogeneous compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 2, p. 647; Type A (ZFC)]. Do `dim`, `ind`, and
`Ind` coincide for every first-countable compact Hausdorff coset space `G / H` of a Hausdorff
topological group `G` by a closed subgroup `H`? -/
def PasynkovFirstCountableAlgebraicallyHomogeneousDimCoincidence : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → FirstCountableTopology X →
    (∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (H : Subgroup G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsClosed (H : Set G) ∧
      ∃ q : G → X, Continuous q ∧ IsOpenMap q ∧ Surjective q ∧
        ∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    (∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X) ∧
    (∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X)

/-- Coincidence of `ind` and `Ind` for arbitrary homogeneous compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 3, p. 648; Type A (ZFC)]. Does `ind(X) = Ind(X)`
hold for every topologically homogeneous compact Hausdorff space `X`? -/
def PasynkovHomogeneousCompactIndEqLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → IsHomogeneousSpace X →
    ∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X

/-- Coincidence of `ind` and `Ind` for separable homogeneous compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 3, p. 648; Type A (ZFC)]. Does `ind(X) = Ind(X)`
hold for every separable topologically homogeneous compact Hausdorff space `X`? -/
def PasynkovHomogeneousSeparableCompactIndEqLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → SeparableSpace X → IsHomogeneousSpace X →
    ∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X

/-- Homogeneous compactum of finite `dim` and arbitrary infinite `trind`
[pearl-2007-open-problems-ii, Ch. 59, Question 4, p. 648; Type A (ZFC)]. For every infinite
countable ordinal `α`, does there exist a topologically homogeneous compact Hausdorff space `X`
with finite covering dimension and `trind(X) = α`? -/
def PasynkovHomogeneousCompactFiniteDimTransfiniteInd : Prop :=
  ∀ α : Ordinal.{0}, (Ordinal.omega0 : Ordinal.{0}) ≤ α →
    α < (Ordinal.omega 1 : Ordinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X) (d : ℕ),
      CompactSpace X ∧ T2Space X ∧ IsHomogeneousSpace X ∧ CoveringDimLe d X ∧
      TransfiniteSmallIndLe α X ∧ ∀ β < α, ¬ TransfiniteSmallIndLe β X

/-- Coincidence of `dim` and `ind` for homogeneous Dugundji compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 6, p. 649; Type A (ZFC)]. Does `dim(X) = ind(X)`
hold for every homogeneous Dugundji compact Hausdorff space `X`? -/
def PasynkovHomogeneousDugundjiCompactDimEqInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsDugundjiCompact X → IsHomogeneousSpace X →
    ∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X

/-- Coincidence of `dim` and `ind` for homogeneous Eberlein compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 7, p. 649; Type A (ZFC)]. Does `dim(X) = ind(X)`
hold for every homogeneous Eberlein compact Hausdorff space `X`? -/
def PasynkovHomogeneousEberleinCompactDimEqInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → EberleinCompactSpace X → IsHomogeneousSpace X →
    ∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X

/-- Coincidence of `dim` and `ind` for homogeneous Valdivia compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 7, p. 649; Type A (ZFC)]. Does `dim(X) = ind(X)`
hold for every homogeneous Valdivia compact Hausdorff space `X`? -/
def PasynkovHomogeneousValdiviaCompactDimEqInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsValdiviaCompact X → IsHomogeneousSpace X →
    ∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X

/-- Coincidence of `dim` and `ind` for first-countable Eberlein compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 7, p. 649; Type A (ZFC)]. Does `dim(X) = ind(X)`
hold for every first-countable Eberlein compact Hausdorff space `X`? -/
def PasynkovFirstCountableEberleinCompactDimEqInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → EberleinCompactSpace X → FirstCountableTopology X →
    ∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X

/-- Coincidence of `dim` and `ind` for perfectly normal Corson compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 7, p. 649; Type A (ZFC)]. Does `dim(X) = ind(X)`
hold for every perfectly normal Corson compact Hausdorff space `X`? -/
def PasynkovPerfectlyNormalCorsonCompactDimEqInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → CorsonCompactSpace X → PerfectlyNormalSpace X →
    ∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X

/-- Compacta with fixed finite `ind = m` and arbitrary transfinite `trInd = α`
[pearl-2007-open-problems-ii, Ch. 59, Question 9, p. 650; Type A (ZFC)]. Does there exist `m ≥ 2`
such that for every infinite countable ordinal `α`, there is a compact Hausdorff space `X` with
`ind(X) = m` and `trInd(X) = α`? -/
def PasynkovCompactFixedSmallIndArbitraryTransfiniteLargeInd : Prop :=
  ∃ m : ℕ, 2 ≤ m ∧ ∀ α : Ordinal.{0}, (Ordinal.omega0 : Ordinal.{0}) ≤ α →
    α < (Ordinal.omega 1 : Ordinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      SmallInductiveDimLe m X ∧ ¬ SmallInductiveDimLe (m - 1) X ∧
      TransfiniteLargeIndLe α X ∧ ∀ β < α, ¬ TransfiniteLargeIndLe β X

/-- Coincidence of `ind` and `Ind` for first-countable Eberlein compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 10, p. 650; Type A (ZFC)]. Does `ind(X) = Ind(X)`
hold for every first-countable Eberlein compact Hausdorff space `X`? -/
def PasynkovFirstCountableEberleinIndEqLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → EberleinCompactSpace X → FirstCountableTopology X →
    ∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X

/-- Coincidence of `ind` and `Ind` for hereditarily normal Valdivia compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 10, p. 650; Type A (ZFC)]. Does `ind(X) = Ind(X)`
hold for every hereditarily normal Valdivia compact Hausdorff space `X`? -/
def PasynkovHereditarilyNormalValdiviaIndEqLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsValdiviaCompact X → CompletelyNormalSpace X →
    ∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X

/-- Fedorchuk's problem on `ind = Ind` for perfectly `κ`-normal compacta
[pearl-2007-open-problems-ii, Ch. 59, Question 11, p. 650; Type A (ZFC)]. Does `ind(X) = Ind(X)`
hold for every perfectly `κ`-normal compact Hausdorff space `X`? -/
def PasynkovPerfectlyKappaNormalCompactIndEqLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsPerfectlyKappaNormal X →
    ∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X

/-- Product of perfectly normal compacta breaking `dim = ind` [pearl-2007-open-problems-ii,
Ch. 59, Question 15, p. 651; Type A (ZFC)]. Do there exist perfectly normal compact Hausdorff
spaces `X` and `Y` with `dim(X) = ind(X)` and `dim(Y) = ind(Y)` (finite), yet
`dim(X × Y) < ind(X × Y)`? -/
def PasynkovPerfectlyNormalCompactProductDimLtInd : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (k : ℕ),
    CompactSpace X ∧ T2Space X ∧ PerfectlyNormalSpace X ∧
    CompactSpace Y ∧ T2Space Y ∧ PerfectlyNormalSpace Y ∧
    (∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X) ∧
    (∀ n : ℕ, CoveringDimLe n Y ↔ SmallInductiveDimLe n Y) ∧
    CoveringDimLe k (X × Y) ∧ ¬ SmallInductiveDimLe k (X × Y)

/-- Product of Dugundji compacta breaking `dim = ind` [pearl-2007-open-problems-ii, Ch. 59,
Question 15, p. 651; Type A (ZFC)]. Do there exist Dugundji compact Hausdorff spaces `X` and `Y`
with `dim(X) = ind(X)` and `dim(Y) = ind(Y)`, yet `dim(X × Y) < ind(X × Y)`? -/
def PasynkovDugundjiCompactProductDimLtInd : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (k : ℕ),
    IsDugundjiCompact X ∧ IsDugundjiCompact Y ∧
    (∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X) ∧
    (∀ n : ℕ, CoveringDimLe n Y ↔ SmallInductiveDimLe n Y) ∧
    CoveringDimLe k (X × Y) ∧ ¬ SmallInductiveDimLe k (X × Y)

/-! ## Chapter 60: Lviv Topological Seminar -/

/-- Cellularity of compact inverse semigroups from their maximal Clifford subsemigroup
[pearl-2007-open-problems-ii, Ch. 60, Question 3.1(a), p. 659; Type A (ZFC)]. If the maximal
Clifford subsemigroup `C` of a compact Hausdorff topological inverse semigroup `S` has the
countable chain condition, must `S` have the countable chain condition? -/
def LvivCompactInverseSemigroupCccFromClifford : Prop :=
  ∀ (S : Type) [Semigroup S] [TopologicalSpace S], IsCompactInverseSemigroup S →
    topCellularity ↥(maxCliffordSet S) ≤ ℵ₀ → topCellularity S ≤ ℵ₀

/-- Separability of compact inverse semigroups from their maximal Clifford subsemigroup
[pearl-2007-open-problems-ii, Ch. 60, Question 3.1(a), p. 659; Type A (ZFC)]. If the maximal
Clifford subsemigroup `C` of a compact Hausdorff topological inverse semigroup `S` is separable,
must `S` be separable? -/
def LvivCompactInverseSemigroupSeparableFromClifford : Prop :=
  ∀ (S : Type) [Semigroup S] [TopologicalSpace S], IsCompactInverseSemigroup S →
    SeparableSpace ↥(maxCliffordSet S) → SeparableSpace S

/-- Cellularity of compact inverse semigroups with second-countable idempotent semilattice
[pearl-2007-open-problems-ii, Ch. 60, Question 3.1(b), p. 659; Type A (ZFC)]. If the maximal
semilattice of idempotents `E` of a compact Hausdorff topological inverse semigroup `S` is
second-countable, must `S` have the countable chain condition? -/
def LvivCompactInverseSemigroupCccFromSecondCountableIdempotents : Prop :=
  ∀ (S : Type) [Semigroup S] [TopologicalSpace S], IsCompactInverseSemigroup S →
    SecondCountableTopology ↥(idempotentSet S) → topCellularity S ≤ ℵ₀

/-- Corson compactness of compact inverse semigroups from their maximal Clifford subsemigroup
[pearl-2007-open-problems-ii, Ch. 60, Question 3.1(d), p. 659; Type A (ZFC)]. If the maximal
Clifford subsemigroup `C` of a compact Hausdorff topological inverse semigroup `S` is Corson
compact, must `S` be Corson compact? -/
def LvivCompactInverseSemigroupCorsonFromClifford : Prop :=
  ∀ (S : Type) [Semigroup S] [TopologicalSpace S], IsCompactInverseSemigroup S →
    CorsonCompactSpace ↥(maxCliffordSet S) → CorsonCompactSpace S

/-- Eberlein compactness of compact inverse semigroups from their maximal Clifford subsemigroup
[pearl-2007-open-problems-ii, Ch. 60, Question 3.1(d), p. 659; Type A (ZFC)]. If the maximal
Clifford subsemigroup `C` of a compact Hausdorff topological inverse semigroup `S` is Eberlein
compact, must `S` be Eberlein compact? -/
def LvivCompactInverseSemigroupEberleinFromClifford : Prop :=
  ∀ (S : Type) [Semigroup S] [TopologicalSpace S], IsCompactInverseSemigroup S →
    EberleinCompactSpace ↥(maxCliffordSet S) → EberleinCompactSpace S

/-- Continuous means on scattered compact Hausdorff spaces [pearl-2007-open-problems-ii, Ch. 60,
Question 3.2, p. 659; Type A (ZFC)]. Does every scattered compact Hausdorff space admit a
continuous commutative idempotent binary operation (a continuous mean)? -/
def LvivScatteredCompactContinuousMean : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → ScatteredSpace X →
    ∃ m : X × X → X, Continuous m ∧ (∀ x : X, m (x, x) = x) ∧ ∀ x y : X, m (x, y) = m (y, x)

/-- Separately continuous means on scattered compact Hausdorff spaces [pearl-2007-open-problems-ii,
Ch. 60, Question 3.2, p. 659; Type A (ZFC)]. Does every scattered compact Hausdorff space admit a
separately continuous commutative idempotent binary operation? -/
def LvivScatteredCompactSeparatelyContinuousMean : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → ScatteredSpace X →
    ∃ m : X × X → X,
      (∀ x : X, Continuous (fun y => m (x, y))) ∧
      (∀ x : X, m (x, x) = x) ∧ ∀ x y : X, m (x, y) = m (y, x)

/-- Maslyuchenko–Mykhaylyuk–Sobchuk problem on `F_σ`-measurable maps `[0, 1] → C_p([0, 1])`
[pearl-2007-open-problems-ii, Ch. 60, Questions 3.3–3.4, p. 660; Type A (ZFC)]. Is every
`F_σ`-measurable map `f : [0, 1] → C_p([0, 1])` of the first Baire class (a pointwise limit of a
sequence of continuous maps)? -/
def LvivFSigmaMeasurableUnitIntervalToCpIsBaireOne : Prop :=
  ∀ f : unitInterval → CpSpace unitInterval,
    (∀ U : Set (CpSpace unitInterval), IsOpen U →
      ∃ F : ℕ → Set unitInterval, (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = f ⁻¹' U) →
    ∃ g : ℕ → unitInterval → CpSpace unitInterval,
      (∀ n, Continuous (g n)) ∧ ∀ x : unitInterval, Tendsto (fun n => g n x) atTop (𝓝 (f x))

/-- Countably compact `WAC`-space that is not an `AC`-space [pearl-2007-open-problems-ii, Ch. 60,
Question 3.5, p. 660; Type A (ZFC)]. Does there exist a countably compact Hausdorff space that is
a `WAC`-space (for subsets with compact closure) yet not an `AC`-space (`k'`-space)? -/
def LvivCountablyCompactWacNotAc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CountablyCompactSpace X ∧ T2Space X ∧
    IsWAPFor (fun C : Set X => IsCompact (closure C)) ∧
    ¬ IsAPFor (fun C : Set X => IsCompact (closure C))

/-- Countably tight topological groups as `AM`-spaces [pearl-2007-open-problems-ii, Ch. 60,
Question 3.6, p. 660; Type A (ZFC)]. Is every Hausdorff topological group of countable tightness
an `AM`-space (approximable at every boundary point by a metrizable subspace)? -/
def LvivCountablyTightGroupIsAmSpace : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G →
    IsAPFor (fun C : Set G => MetrizableSpace ↥C)

/-- Countably tight topological groups as `AD`-spaces (`AP`-spaces) [pearl-2007-open-problems-ii,
Ch. 60, Question 3.6, p. 660; Type A (ZFC)]. Is every Hausdorff topological group of countable
tightness an `AD`-space (approximable at every boundary point by a discrete subspace)? -/
def LvivCountablyTightGroupIsAdSpace : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G →
    IsAPFor (fun C : Set G => IsDiscrete C)

/-- Free topological group of an `AM`-space [pearl-2007-open-problems-ii, Ch. 60, Question 3.7,
p. 660; Type A (ZFC)]. If a Tychonoff space `X` is an `AM`-space, must its Markov free topological
group `F(X)` be an `AM`-space? -/
def LvivFreeTopGroupOfAmSpaceIsAmSpace : Prop :=
  ∀ (X F : Type) [TopologicalSpace X] [Group F] [TopologicalSpace F],
    T35Space X → IsAPFor (fun C : Set X => MetrizableSpace ↥C) →
    IsMarkovFreeTopGroup X F → IsAPFor (fun C : Set F => MetrizableSpace ↥C)

/-- Every countable regular space is an `AM`-space [pearl-2007-open-problems-ii, Ch. 60,
Question 3.9, p. 660; Type A (ZFC)]. Is every countable regular `T₁` space an `AM`-space? -/
def LvivCountableRegularSpaceIsAmSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Countable X → RegularSpace X → T1Space X →
    IsAPFor (fun C : Set X => MetrizableSpace ↥C)

/-- Shchepin's problem: every normal bicommutative functor on `Comp` is open
[pearl-2007-open-problems-ii, Ch. 60, Question 5.1, p. 664; Type A (ZFC)]. Is every normal
bicommutative endofunctor on the category of compact Hausdorff spaces an open functor? -/
def LvivShchepinNormalBicommutativeFunctorIsOpen : Prop :=
  ∀ (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y),
    IsNormalCompFunctor FObj FTop FMap → IsBicommutativeFunctor FObj FMap →
    IsOpenFunctor FObj FTop FMap

/-- Every normal open functor on `Comp` is open-bicommutative [pearl-2007-open-problems-ii,
Ch. 60, Question 5.2, p. 664; Type A (ZFC)]. Is every normal open endofunctor on the category of
compact Hausdorff spaces open-bicommutative? -/
def LvivNormalOpenFunctorIsOpenBicommutative : Prop :=
  ∀ (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y),
    IsNormalCompFunctor FObj FTop FMap → IsOpenFunctor FObj FTop FMap →
    IsOpenBicommutativeFunctor FObj FTop FMap

/-- Existence of a universal normal functor on `Comp` [pearl-2007-open-problems-ii, Ch. 60,
Question 5.3, p. 664; Type A (ZFC)]. Does there exist a normal endofunctor `F` on `Comp` into
which every normal endofunctor `G` embeds via a natural transformation of embeddings? -/
def LvivUniversalNormalFunctorOnComp : Prop :=
  ∃ (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y),
    IsNormalCompFunctor FObj FTop FMap ∧
    ∀ (GObj : ∀ (X : Type) [TopologicalSpace X], Type)
      (GTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (GObj X))
      (GMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
        (X → Y) → GObj X → GObj Y),
      IsNormalCompFunctor GObj GTop GMap →
      ∃ η : ∀ (X : Type) [TopologicalSpace X], GObj X → FObj X,
        (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
          @IsEmbedding (GObj X) (FObj X) (GTop X) (FTop X) (η X)) ∧
        ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
          CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
          ∀ f : X → Y, Continuous f → ∀ z : GObj X, η Y (GMap f z) = FMap f (η X z)

/-- Existence of a couniversal normal functor on `Comp` [pearl-2007-open-problems-ii, Ch. 60,
Question 5.4, p. 664; Type A (ZFC)]. Does there exist a normal endofunctor `F` on `Comp` of which
every normal endofunctor `G` is a quotient functor? -/
def LvivCouniversalNormalFunctorOnComp : Prop :=
  ∃ (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y),
    IsNormalCompFunctor FObj FTop FMap ∧
    ∀ (GObj : ∀ (X : Type) [TopologicalSpace X], Type)
      (GTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (GObj X))
      (GMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
        (X → Y) → GObj X → GObj Y),
      IsNormalCompFunctor GObj GTop GMap →
      ∃ η : ∀ (X : Type) [TopologicalSpace X], FObj X → GObj X,
        (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
          @Continuous (FObj X) (GObj X) (FTop X) (GTop X) (η X) ∧ Surjective (η X)) ∧
        ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
          CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
          ∀ f : X → Y, Continuous f → ∀ z : FObj X, η Y (FMap f z) = GMap f (η X z)

/-- Every normal functor as a quotient of a zero-dimensional normal functor
[pearl-2007-open-problems-ii, Ch. 60, Question 5.5, p. 664; Type A (ZFC)]. Is every normal
endofunctor on `Comp` a quotient functor of a normal endofunctor preserving zero-dimensionality? -/
def LvivNormalFunctorQuotientOfZeroDimNormalFunctor : Prop :=
  ∀ (GObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (GTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (GObj X))
    (GMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → GObj X → GObj Y),
    IsNormalCompFunctor GObj GTop GMap →
    ∃ (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
      (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
      (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
        (X → Y) → FObj X → FObj Y),
      IsNormalCompFunctor FObj FTop FMap ∧
      (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
        CoveringDimLe 0 X → @CoveringDimLe 0 (FObj X) (FTop X)) ∧
      ∃ η : ∀ (X : Type) [TopologicalSpace X], FObj X → GObj X,
        (∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
          @Continuous (FObj X) (GObj X) (FTop X) (GTop X) (η X) ∧ Surjective (η X)) ∧
        ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
          CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
          ∀ f : X → Y, Continuous f → ∀ z : FObj X, η Y (FMap f z) = GMap f (η X z)

/-- Shchepin's homeomorphism-lifting problem for normal functor powers
[pearl-2007-open-problems-ii, Ch. 60, Question 5.6, p. 665; Type A (ZFC)]. For a compact metrizable
space `X`, an uncountable index set `I`, and a normal functor `F`, does `F(pr^I) : F((X × X)^I) →
F(X^I)` lift every autohomeomorphism of `F(X^I)`? -/
def LvivShchepinNormalFunctorHomeomorphismLifting : Prop :=
  ∀ (X I : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X → ℵ₀ < #I →
    ∀ (FObj : ∀ (Y : Type) [TopologicalSpace Y], Type)
      (FTop : ∀ (Y : Type) [TopologicalSpace Y], TopologicalSpace (FObj Y))
      (FMap : ∀ {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z],
        (Y → Z) → FObj Y → FObj Z),
      IsNormalCompFunctor FObj FTop FMap →
      let pr : (I → X × X) → (I → X) := fun p i => (p i).1
      ∀ h : @Homeomorph (FObj (I → X)) (FObj (I → X)) (FTop (I → X)) (FTop (I → X)),
        ∃ h' : @Homeomorph (FObj (I → X × X)) (FObj (I → X × X))
            (FTop (I → X × X)) (FTop (I → X × X)),
          ∀ z : FObj (I → X × X), FMap pr (h' z) = h (FMap pr z)

/-- Multiplicative `τ`-normal functors as power functors [pearl-2007-open-problems-ii, Ch. 60,
Question 5.7, p. 665; Type A (ZFC)]. Is every multiplicative `τ`-normal functor (preserving binary
products) of minimal weight `τ > ℵ₀` naturally isomorphic to the power functor `X ↦ X^I` with
`#I = τ`? The functor is considered on compact Hausdorff spaces only, so the isomorphism is
required there. -/
def LvivMultiplicativeTauNormalFunctorIsPower : Prop :=
  ∀ (τ : Cardinal.{0})
    (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y),
    IsTauNormalCompFunctor τ FObj FTop FMap →
    (∀ κ < τ, ¬ IsTauNormalCompFunctor κ FObj FTop FMap) →
    (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
      Bijective (fun z : FObj (X × Y) => (FMap Prod.fst z, FMap Prod.snd z))) →
    ∃ (I : Type), #I = τ ∧
      ∃ η : ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
        @Homeomorph (FObj X) (I → X) (FTop X) inferInstance,
        ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
          (hX : CompactSpace X) (hX' : T2Space X) (hY : CompactSpace Y) (hY' : T2Space Y),
          ∀ f : X → Y, Continuous f → ∀ (z : FObj X) (i : I),
            η Y hY hY' (FMap f z) i = f (η X hX hX' z i)

/-! ## Chapter 61: Bizerte–Sfax–Tunis Seminar -/

/-- `S`-ifiability of semispectral spaces [pearl-2007-open-problems-ii, Ch. 61, Problem BST 1,
p. 671; Type A (ZFC)]. Does every semispectral space admit a reflection (`S`-ification) into the
category of spectral spaces and spectral maps (maps pulling back ICO sets to ICO sets)? -/
def BstSemispectralSIfiableIsHSpectralifiable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsSemispectralSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (p : X → Y),
      IsSpectralSpace Y ∧ IsSpectralMap p ∧
      ∀ (Z : Type) [TopologicalSpace Z], IsSpectralSpace Z →
        ∀ f : X → Z, IsSpectralMap f →
          ∃! g : Y → Z, IsSpectralMap g ∧ ∀ x : X, g (p x) = f x

/-- Reflectivity of Jacobson spectral spaces in `Top` [pearl-2007-open-problems-ii, Ch. 61,
Problem BST 2, p. 671; Type A (ZFC)]. Does every topological space admit a reflection into the
full subcategory of Jacobson spectral (`jacspectral`) spaces? -/
def BstEveryTopSpaceJacspectralifiable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ∃ (Y : Type) (_ : TopologicalSpace Y) (p : X → Y),
      IsJacSpectralSpace Y ∧ Continuous p ∧
      ∀ (Z : Type) [TopologicalSpace Z], IsJacSpectralSpace Z →
        ∀ f : X → Z, Continuous f →
          ∃! g : Y → Z, Continuous g ∧ ∀ x : X, g (p x) = f x

/-- `GS`-ifiability of semispectral spaces [pearl-2007-open-problems-ii, Ch. 61, Problem BST 3,
p. 671; Type A (ZFC)]. Does every semispectral space admit a reflection (`GS`-ification) into the
category of Goldman spectral spaces and spectral maps? -/
def BstSemispectralGoldspectralifiableIsHSpectralifiable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsSemispectralSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (p : X → Y),
      IsGoldSpectralSpace Y ∧ IsSpectralMap p ∧
      ∀ (Z : Type) [TopologicalSpace Z], IsGoldSpectralSpace Z →
        ∀ f : X → Z, IsSpectralMap f →
          ∃! g : Y → Z, IsSpectralMap g ∧ ∀ x : X, g (p x) = f x

/-- Regular homeomorphisms of `ℝ^p` with bounded orbits [pearl-2007-open-problems-ii, Ch. 61,
Problem BST 5, p. 672; Type A (ZFC)]. For `p ≥ 3`, is every regular homeomorphism of `ℝ^p` whose
orbits are all bounded topologically conjugate to a Euclidean isometry? -/
def BstBoundedRegularHomeoEuclideanConjugateToIsometry : Prop :=
  ∀ (p : ℕ), 3 ≤ p → ∀ f : (Fin p → ℝ) ≃ₜ (Fin p → ℝ),
    (∀ x : Fin p → ℝ, ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
      ∀ y : Fin p → ℝ, dist x y < δ →
        ∀ n : ℕ, dist (f^[n] x) (f^[n] y) < ε ∧ dist (f.symm^[n] x) (f.symm^[n] y) < ε) →
    (∀ x : Fin p → ℝ, ∃ R : ℝ,
      ∀ n : ℕ, dist (f^[n] x) 0 ≤ R ∧ dist (f.symm^[n] x) 0 ≤ R) →
    ∃ h : (Fin p → ℝ) ≃ₜ (Fin p → ℝ),
      let g : (Fin p → ℝ) → (Fin p → ℝ) := fun x => h (f (h.symm x))
      ∀ x y : Fin p → ℝ,
        Finset.univ.sum (fun i : Fin p => (g x i - g y i) ^ 2) =
        Finset.univ.sum (fun i : Fin p => (x i - y i) ^ 2)

/-- Rigidity of regular homeomorphisms of `ℝ^p` [pearl-2007-open-problems-ii, Ch. 61,
Problem BST 6, p. 672; Type A (ZFC)]. For `p ≥ 3`, if a regular homeomorphism of `ℝ^p` equals the
identity on a nonempty open subset, must it be the identity on all of `ℝ^p`? -/
def BstRegularHomeoEuclideanIdentityOnOpenIsIdentity : Prop :=
  ∀ (p : ℕ), 3 ≤ p → ∀ f : (Fin p → ℝ) ≃ₜ (Fin p → ℝ),
    (∀ x : Fin p → ℝ, ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
      ∀ y : Fin p → ℝ, dist x y < δ →
        ∀ n : ℕ, dist (f^[n] x) (f^[n] y) < ε ∧ dist (f.symm^[n] x) (f.symm^[n] y) < ε) →
    (∃ U : Set (Fin p → ℝ), IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, f x = x) →
    ∀ x : Fin p → ℝ, f x = x

/-- Pointwise periodic non-regular homeomorphism on a planar Peano continuum
[pearl-2007-open-problems-ii, Ch. 61, Problem BST 7, p. 672; Type A (ZFC)]. Does there exist a
compact, arc-connected, locally arc-connected nonempty subspace `E ⊆ ℝ²` admitting a pointwise
periodic homeomorphism that is not regular? -/
def BstPointwisePeriodicNonRegularHomeoPlanarPeanoContinuum : Prop :=
  ∃ (E : Set (ℝ × ℝ)), IsCompact E ∧ E.Nonempty ∧
    ArcConnectedSpace ↥E ∧ LocallyArcConnectedSpace ↥E ∧
    ∃ f : ↥E ≃ₜ ↥E,
      (∀ x : ↥E, ∃ n : ℕ, 0 < n ∧ f^[n] x = x) ∧
      ¬ (∀ x : ↥E, ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
        ∀ y : ↥E, dist x y < δ →
          ∀ n : ℕ, dist (f^[n] x) (f^[n] y) < ε ∧ dist (f.symm^[n] x) (f.symm^[n] y) < ε)

/-! ## Chapter 63: Galway Topology Colloquium -/

/-- Metacompactness from compactly parameterized open `F_σ` universals
[pearl-2007-open-problems-ii, Ch. 63, Question 1.4, p. 681; Type A (ZFC)]. Must every Tychonoff
space admitting an open `F_σ` universal parameterized by a compact Hausdorff space be
metacompact? -/
def GalwayOpenFSigmaUniversalCompactImpliesMetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → CompactSpace Y → T2Space Y → HasOpenFSigmaUniversal X Y → MetacompactSpace X

/-- Zero-set universal parameterized by compact times second-countable
[pearl-2007-open-problems-ii, Ch. 63, Question 1.5, p. 681; Type A (ZFC)]. If a Tychonoff space
`X` admits a zero-set universal parameterized by `K × M` with `K` compact Hausdorff and `M`
second-countable Hausdorff, must `X` be metrizable? -/
def GalwayZeroSetUniversalCompactTimesSecondCountableMetrizable : Prop :=
  ∀ (X K M : Type) [TopologicalSpace X] [TopologicalSpace K] [TopologicalSpace M],
    T35Space X → CompactSpace K → T2Space K → SecondCountableTopology M → T2Space M →
    HasZeroSetUniversal X (K × M) → MetrizableSpace X

/-- Continuous function universal parameterized by a Lindelöf `Σ`-space
[pearl-2007-open-problems-ii, Ch. 63, Question 1.7, p. 682; Type A (ZFC)]. If a Tychonoff space
`X` admits a continuous function universal parameterized by a Lindelöf `Σ`-space, must `X` be
metrizable? -/
def GalwayContinuousUniversalLindelofSigmaMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → IsLindelofSigmaSpace Y → HasContinuousUniversal X Y → MetrizableSpace X

/-- Compact non-metrizable space with an open universal parameterized by a hereditarily Lindelöf
space [pearl-2007-open-problems-ii, Ch. 63, Question 1.8, p. 682; Type C (Consistency)]. Is it
consistent that there exists a non-metrizable compact Hausdorff space admitting an open set
universal parameterized by a hereditarily Lindelöf regular Hausdorff space? -/
def GalwayCompactNonMetrizableOpenUniversalHereditarilyLindelof : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    CompactSpace X ∧ T2Space X ∧ ¬ MetrizableSpace X ∧
    RegularSpace Y ∧ T2Space Y ∧ HereditarilyLindelofSpace Y ∧ HasOpenUniversal X Y

/-- Compact space with an open universal parameterized by a hereditarily ccc space
[pearl-2007-open-problems-ii, Ch. 63, Question 1.9, p. 682; Type C (Consistency)]. Is it
consistent that every compact Hausdorff space admitting an open set universal parameterized by a
regular Hausdorff hereditarily ccc space is second-countable? -/
def GalwayCompactOpenUniversalHereditarilyCccMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → RegularSpace Y → T2Space Y →
    (∀ S : Set Y, topCellularity ↥S ≤ ℵ₀) → HasOpenUniversal X Y → SecondCountableTopology X

/-- Open universal with `hL(X) > hL(Y)` in ZFC [pearl-2007-open-problems-ii, Ch. 63,
Question 1.10, p. 682; Type A (ZFC)]. Do there exist in ZFC regular Hausdorff spaces `X` and `Y`
such that `X` has an open set universal parameterized by `Y` and `hL(X) > hL(Y)`? -/
def GalwayOpenUniversalExceedsHereditaryLindelofZfc : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    RegularSpace X ∧ T2Space X ∧ RegularSpace Y ∧ T2Space Y ∧
    HasOpenUniversal X Y ∧ topHereditaryLindelof Y < topHereditaryLindelof X

/-- Zero-set universal with `hL(X) > hL(Y)` in ZFC [pearl-2007-open-problems-ii, Ch. 63,
Question 1.10, p. 682; Type A (ZFC)]. Do there exist in ZFC Tychonoff spaces `X` and `Y` such
that `X` has a zero-set universal parameterized by `Y` and `hL(X) > hL(Y)`? -/
def GalwayZeroSetUniversalExceedsHereditaryLindelofZfc : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    T35Space X ∧ T35Space Y ∧ HasZeroSetUniversal X Y ∧
    topHereditaryLindelof Y < topHereditaryLindelof X

/-- Compact space with a `Σ⁰_ω` universal parameterized by a second-countable space
[pearl-2007-open-problems-ii, Ch. 63, Question 1.11, p. 683; Type C (Consistency)]. Is it
consistent that every compact Hausdorff space admitting a `Σ⁰_ω` universal parameterized by a
regular Hausdorff second-countable space is metrizable? -/
def GalwayCompactSigmaOmegaUniversalSecondCountableMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → T2Space X → RegularSpace Y → T2Space Y → SecondCountableTopology Y →
    HasSigmaOmegaUniversal X Y → MetrizableSpace X

/-- Compact union of first-countable points and an HS/HL subspace under `2^{ℵ₀} < 2^{ℵ₁}`
[pearl-2007-open-problems-ii, Ch. 63, Question 1.12, p. 683; Type C (Consistency)]. Is it
consistent with `2^{ℵ₀} < 2^{ℵ₁}` that every compact Hausdorff space partitioned into a set `A`
of points of countable character and a hereditarily separable hereditarily Lindelöf set `B` is
hereditarily Lindelöf? -/
def GalwayCompactFirstCountablePlusHsHlIsHl : Prop :=
  (2 : Cardinal.{0}) ^ ℵ₀ < (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) ∧
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    ∀ A B : Set X, Disjoint A B → A ∪ B = univ →
      (∀ a ∈ A, topCharacterAt X a ≤ ℵ₀) →
      HereditarilySeparableSpace ↥B → HereditarilyLindelofSpace ↥B →
      HereditarilyLindelofSpace X

/-- Realizing every poset of cardinality `𝔠⁺` within `P(ℝ)` under embeddability
[pearl-2007-open-problems-ii, Ch. 63, Question 2.1, p. 684; Type A (ZFC)]. Does every partially
ordered set of cardinality `𝔠⁺` embed order-isomorphically into the subspaces of `ℝ` ordered by
topological embeddability? -/
def GalwayEveryPosetCardSuccContinuumRealizableInReals : Prop :=
  ∀ (P : Type) [PartialOrder P], #P = Order.succ 𝔠 →
    ∃ θ : P → Set ℝ, Injective θ ∧
      ∀ p q : P, p ≤ q ↔ ∃ e : ↥(θ p) → ↥(θ q), IsEmbedding e

/-- Four-space bottleneck problem for countable spaces [pearl-2007-open-problems-ii, Ch. 63,
Question 2.7, p. 685; Type A (ZFC)]. Do there exist four topologies on `ℕ` such that every
topology on `ℕ` is comparable under topological embeddability with at least one of them? -/
def GalwayFourSpaceBottleneckCountable : Prop :=
  ∃ t : Fin 4 → TopologicalSpace ℕ,
    ∀ s : TopologicalSpace ℕ, ∃ i : Fin 4,
      (∃ e : ℕ → ℕ, @IsEmbedding ℕ ℕ s (t i) e) ∨
      (∃ e : ℕ → ℕ, @IsEmbedding ℕ ℕ (t i) s e)

/-- Single measurable cardinal and non-collectionwise-Hausdorff `MCP` spaces
[pearl-2007-open-problems-ii, Ch. 63, Question 3.1, p. 685; Type C (Consistency)]. Does the
existence of a measurable cardinal imply the existence of a `T₁` monotonically countably
paracompact space that is not collectionwise Hausdorff? The source asks this under the existence of
a measurable cardinal; the statement here drops that hypothesis, so a proof from it shows the
statement consistent. -/
def GalwaySingleMeasurableCardinalNonCwhMcp : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ IsMonotonicallyCountablyParacompact X ∧ ¬ IsCollectionwiseHausdorff X

/-- Single measurable cardinal and non-collectionwise-Hausdorff `MCP` spaces
[pearl-2007-open-problems-ii, Ch. 63, Question 3.1, p. 685; Type B (Conditional)]. Does the
existence of a measurable cardinal imply the existence of a `T₁` monotonically countably paracompact
space that is not collectionwise Hausdorff? This is the question as the source poses it, under the
existence of a measurable cardinal; TBE-OP-1709 states the conclusion alone. It is a model question:
a model of the existence of a measurable cardinal in which the conclusion fails answers it. -/
def GalwaySingleMeasurableCardinalNonCwhMcpConditional : Prop :=
  (∃ (κ : Type) (U : Ultrafilter κ),
    ℵ₀ < #κ ∧ (∀ x : κ, U ≠ pure x) ∧
    ∀ A : ℕ → Set κ, (∀ n, A n ∈ U) → (⋂ n, A n) ∈ U) →
    GalwaySingleMeasurableCardinalNonCwhMcp

/-- Does `nMCP` imply `MCP`? [pearl-2007-open-problems-ii, Ch. 63, Question 3.2, p. 685;
Type A (ZFC)]. Is every `T₁` nowhere-dense monotonically countably paracompact space monotonically
countably paracompact? -/
def GalwayNowhereDenseMcpImpliesMcp : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T1Space X → IsNowhereDenseMCP X →
    IsMonotonicallyCountablyParacompact X

/-- Locally connected, locally compact, `δ`-normal Moore spaces [pearl-2007-open-problems-ii,
Ch. 63, Question 3.5, p. 686; Type A (ZFC)]. Is every locally connected, locally compact,
`δ`-normal Moore space metrizable? -/
def GalwayLocallyCompactLocallyConnectedDeltaNormalMooreMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    LocallyConnectedSpace X → LocallyCompactSpace X → IsDeltaNormal X →
    IsMooreSpace X → MetrizableSpace X

/-- Monotonically `δ`-normal space that is not monotonically normal [pearl-2007-open-problems-ii,
Ch. 63, Question 3.6, p. 686; Type A (ZFC)]. Does there exist a Tychonoff monotonically
`δ`-normal space that is not monotonically normal? -/
def GalwayMonotonicallyDeltaNormalNotMonotonicallyNormal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsMonotonicallyDeltaNormal X ∧ ¬ IsMonotonicallyNormal X

/-- Perfectly normal manifold with Dowker square [pearl-2007-open-problems-ii, Ch. 63,
Question 3.7, p. 686; Type C (Consistency)]. Is it consistent that there exists a perfectly
normal connected `n`-manifold `M` whose square `M × M` is a Dowker space? -/
def GalwayPerfectlyNormalManifoldDowkerSquare : Prop :=
  ∃ (n : ℕ) (M : Type) (_ : TopologicalSpace M),
    1 ≤ n ∧ IsTopManifold n M ∧ PerfectlyNormalSpace M ∧ IsDowkerSpace (M × M)

/-- Topological group with a Dowker square [pearl-2007-open-problems-ii, Ch. 63, Question 3.9,
p. 686; Type A (ZFC)]. Does there exist a Hausdorff topological group `G` whose square `G × G` is
a Dowker space? -/
def GalwayTopologicalGroupDowkerSquare : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ IsDowkerSpace (G × G)

/-- Moore spaces with a sharp base have a uniform base [pearl-2007-open-problems-ii, Ch. 63,
Question 3.13, p. 687; Type A (ZFC)]. Does every Moore space with a sharp base admit a uniform
base? -/
def GalwayMooreSharpBaseHasUniformBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMooreSpace X → HasSharpBase X → HasUniformBase X

/-- Dowker space with a sharp base [pearl-2007-open-problems-ii, Ch. 63, Question 3.14, p. 687;
Type A (ZFC)]. Does there exist a Dowker space admitting a sharp base? -/
def GalwayDowkerSpaceWithSharpBase : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsDowkerSpace X ∧ HasSharpBase X

/-! ## Chapter 64: de Jager & Künzi — The Lattice of Quasi-Uniformities -/

/-- Non-transitive anti-atom of the lattice of quasi-uniformities [pearl-2007-open-problems-ii,
Ch. 64, Question 2, p. 694; Type A (ZFC)]. Does there exist a set `X` and an anti-atom of
`(q(X), ⊆)` that is not transitive? -/
def KunziNonTransitiveAntiAtomQuasiUniformity : Prop :=
  ∃ (X : Type) (𝒬 : Filter (X × X)),
    IsAntiAtomQuasiUniformity 𝒬 ∧ ¬ IsTransitiveQuasiUniformity 𝒬

/-- Every quasi-uniformity as an infimum of anti-atoms [pearl-2007-open-problems-ii, Ch. 64,
Question 3, p. 694; Type A (ZFC)]. Is every quasi-uniformity on a set `X` equal to the infimum
(intersection of entourage filters) of a family of anti-atoms of `(q(X), ⊆)`? -/
def KunziEveryQuasiUniformityInfOfAntiAtoms : Prop :=
  ∀ (X : Type) (𝒬 : Filter (X × X)), IsQuasiUniformity 𝒬 →
    ∃ 𝒜 : Set (Filter (X × X)), (∀ ℛ ∈ 𝒜, IsAntiAtomQuasiUniformity ℛ) ∧
      (∀ ℛ ∈ 𝒜, ℛ ≤ 𝒬) ∧
      ∀ 𝒮 : Filter (X × X), IsQuasiUniformity 𝒮 → (∀ ℛ ∈ 𝒜, ℛ ≤ 𝒮) → 𝒬 ≤ 𝒮

/-- Maximal quasi-uniformity omitting a preorder is an anti-atom [pearl-2007-open-problems-ii,
Ch. 64, Question 4, p. 694; Type A (ZFC)]. For every preorder `T` on a set `X`, must every
maximal quasi-uniformity `𝒬` not containing `T` be an anti-atom of `(q(X), ⊆)`? -/
def KunziMaximalQuasiUniformityOmittingPreorderIsAntiAtom : Prop :=
  ∀ (X : Type) (T : Set (X × X)),
    (∀ x, (x, x) ∈ T) → (∀ x y z, (x, y) ∈ T → (y, z) ∈ T → (x, z) ∈ T) →
    ∀ 𝒬 : Filter (X × X), IsQuasiUniformity 𝒬 → T ∉ 𝒬 →
      (∀ ℛ : Filter (X × X), IsQuasiUniformity ℛ → (∀ U ∈ 𝒬, U ∈ ℛ) → T ∉ ℛ → ℛ = 𝒬) →
      IsAntiAtomQuasiUniformity 𝒬

/-! ## Chapter 65: Karasev, Tuncali & Valov — Topology in North Bay -/

/-- Gutev's lifting problem for open maps onto metrizable `C`-spaces [pearl-2007-open-problems-ii,
Ch. 65, Problem 3.1, p. 701; Type A (ZFC)]. If `f : X → Y` is an open continuous surjection
between metrizable spaces with `Y` a `C`-space and every fiber compact and perfect (without
isolated points), does `f` factor through a continuous surjection `g : X → Y × [0, 1]`? -/
def NorthBayGutevOpenMapCspaceLiftsToIntervalProduct : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    MetrizableSpace X → MetrizableSpace Y → IsCSpace Y →
    ∀ f : X → Y, Continuous f → IsOpenMap f → Surjective f →
      (∀ y : Y, IsCompact (f ⁻¹' {y}) ∧
        ∀ x ∈ f ⁻¹' {y}, ∀ U : Set X, IsOpen U → x ∈ U → ∃ z ∈ f ⁻¹' {y} ∩ U, z ≠ x) →
      ∃ g : X → Y × unitInterval, Continuous g ∧ Surjective g ∧ ∀ x : X, (g x).1 = f x

/-- Gutev's disjoint closed sections problem for `C`-spaces [pearl-2007-open-problems-ii, Ch. 65,
Problem 3.3, p. 702; Type A (ZFC)]. Under the hypotheses of Problem 3.1, do there exist disjoint
closed subsets `F, H ⊆ X` with `f '' F = univ` and `f '' H = univ`? -/
def NorthBayGutevOpenMapCspaceDisjointClosedSurjectiveSections : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    MetrizableSpace X → MetrizableSpace Y → IsCSpace Y →
    ∀ f : X → Y, Continuous f → IsOpenMap f → Surjective f →
      (∀ y : Y, IsCompact (f ⁻¹' {y}) ∧
        ∀ x ∈ f ⁻¹' {y}, ∀ U : Set X, IsOpen U → x ∈ U → ∃ z ∈ f ⁻¹' {y} ∩ U, z ≠ x) →
      ∃ F H : Set X, IsClosed F ∧ IsClosed H ∧ Disjoint F H ∧
        f '' F = univ ∧ f '' H = univ

/-- Gutev's proper u.s.c. selection problem for `C`-spaces [pearl-2007-open-problems-ii, Ch. 65,
Problem 3.4, p. 702; Type A (ZFC)]. For a metrizable `C`-space `Y`, metrizable `X`, and an l.s.c.
compact-valued map `ϕ : Y → 𝒞(X)` with perfect values, does there exist a u.s.c. compact-valued
selection `θ` with `θ y ⊂neq ϕ y` for all `y`? -/
def NorthBayGutevLscPerfectCompactValuedProperUscSelection : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    MetrizableSpace X → MetrizableSpace Y → IsCSpace Y →
    ∀ ϕ : Y → Set X, IsLscCompactValued ϕ →
      (∀ y : Y, ∀ x ∈ ϕ y, ∀ U : Set X, IsOpen U → x ∈ U → ∃ z ∈ ϕ y ∩ U, z ≠ x) →
      ∃ θ : Y → Set X, IsUscCompactValued θ ∧ ∀ y : Y, θ y ⊆ ϕ y ∧ (ϕ y \ θ y).Nonempty

/-- Selection characterization of metrizable `C`-spaces [pearl-2007-open-problems-ii, Ch. 65,
Problem 3.5, p. 702; Type A (ZFC)]. Is a metrizable space `Y` a `C`-space if and only if every
l.s.c. compact-valued map `ϕ : Y → 𝒞(X)` into any metrizable space `X` with perfect values admits
two disjoint u.s.c. compact-valued selections? -/
def NorthBayMetrizableCSpaceDisjointUscSelectionCharacterization : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], MetrizableSpace Y →
    (IsCSpace Y ↔
      ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X →
        ∀ ϕ : Y → Set X, IsLscCompactValued ϕ →
          (∀ y : Y, ∀ x ∈ ϕ y, ∀ U : Set X, IsOpen U → x ∈ U → ∃ z ∈ ϕ y ∩ U, z ≠ x) →
          ∃ θ₁ θ₂ : Y → Set X, IsUscCompactValued θ₁ ∧ IsUscCompactValued θ₂ ∧
            ∀ y : Y, θ₁ y ⊆ ϕ y ∧ θ₂ y ⊆ ϕ y ∧ Disjoint (θ₁ y) (θ₂ y))

/-- Factorizing a `k`-dimensional map through a compactum of dimension `dim(X) - k`
[pearl-2007-open-problems-ii, Ch. 65, Problem 4.2, p. 704; Type A (ZFC)]. If `f : X → Y` is a
continuous surjection between finite-dimensional compact metrizable spaces whose fibers have
dimension at most `k ≤ dim(X)`, does there exist a compact metrizable `Z` with
`dim(Z) ≤ dim(X) - k` and continuous `g : Y → Z` such that `g ∘ f` still has `≤ k`-dimensional
fibers? -/
def NorthBayFactorizeKDimMapThroughCodimCompactum : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (d k : ℕ),
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    CoveringDimLe d X → k ≤ d →
    ∀ f : X → Y, Continuous f → Surjective f →
      (∀ y : Y, CoveringDimLe k ↥(f ⁻¹' {y})) →
      ∃ (Z : Type) (_ : TopologicalSpace Z) (g : Y → Z),
        CompactSpace Z ∧ MetrizableSpace Z ∧ CoveringDimLe (d - k) Z ∧
        Continuous g ∧ ∀ z : Z, CoveringDimLe k ↥((g ∘ f) ⁻¹' {z})

/-- Minimal dimension of Polish spaces with `m-DD^{n, n}` [pearl-2007-open-problems-ii, Ch. 65,
Problem 4.3, p. 704; Type A (ZFC)]. For all `m, n : ℕ`, is the minimal covering dimension of a
Polish space possessing the `m-DD^{n, n}`-property equal to `n + ⌈(m + 1) / 2⌉`? -/
def NorthBayMinimalDimPolishParametricDisjointDisks : Prop :=
  ∀ m n : ℕ,
    (∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ PolishSpace X ∧ HasParametricDisjointDisks m n n X ∧
      CoveringDimLe (n + (m + 2) / 2) X) ∧
    ∀ (X : Type) [TopologicalSpace X],
      Nonempty X → PolishSpace X → HasParametricDisjointDisks m n n X →
      ¬ CoveringDimLe (n + (m + 2) / 2 - 1) X

/-- Codimension-one manifold factors and `1-DD^{1, 1}` [pearl-2007-open-problems-ii, Ch. 65,
Problem 4.5, p. 704; Type A (ZFC)]. If `X × ℝ` is a topological `n`-manifold with `n ≥ 5`, must
`X` satisfy the parametric disjoint-disks property `1-DD^{1, 1}`? -/
def NorthBayCodimensionOneManifoldFactorOneDd11 : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X], 5 ≤ n → T35Space X →
    IsTopManifold n (X × ℝ) → HasParametricDisjointDisks 1 1 1 X

/-- Rim-metrizable locally connected continua without nondegenerate metric subcontinua
[pearl-2007-open-problems-ii, Ch. 65, Problem 5.4, p. 706; Type A (ZFC)]. Must every locally
connected, rim-metrizable continuum containing no nondegenerate metrizable subcontinuum be
rim-finite? -/
def NorthBayRimMetrizableNoMetricSubcontinuumIsRimFinite : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsContinuum X → LocallyConnectedSpace X →
    IsRimProp (fun Y _ => MetrizableSpace Y) X →
    (∀ K : Set X, IsCompact K → IsConnected K → K.Nontrivial → ¬ MetrizableSpace ↥K) →
    IsRimProp (fun Y _ => Finite Y) X

/-- Separable Suslinian continua are hereditarily separable [pearl-2007-open-problems-ii, Ch. 65,
Problem 5.5, p. 706; Type A (ZFC)]. Is every separable Suslinian continuum hereditarily
separable? -/
def NorthBaySeparableSuslinianContinuumHereditarilySeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsSuslinianContinuum X → SeparableSpace X →
    HereditarilySeparableSpace X

/-- Locally connected Suslinian continua are connected by ordered arcs
[pearl-2007-open-problems-ii, Ch. 65, Problem 5.6, p. 706; Type A (ZFC)]. Is every locally
connected Suslinian continuum connected by generalized arcs (compact connected linearly ordered
topological spaces)? -/
def NorthBayLocallyConnectedSuslinianContinuumArcwiseConnected : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsSuslinianContinuum X → LocallyConnectedSpace X →
    ∀ x y : X, x ≠ y →
      ∃ (A : Type) (tA : TopologicalSpace A) (o : LinearOrder A),
        @OrderTopology A tA o.toPreorder ∧ @CompactSpace A tA ∧ @ConnectedSpace A tA ∧
        ∃ e : A → X, @IsEmbedding A X tA _ e ∧ x ∈ range e ∧ y ∈ range e

/-- Rim-weight bounded by the Suslinian number [pearl-2007-open-problems-ii, Ch. 65,
Problem 5.7, p. 707; Type A (ZFC)]. Does `rim-w(X) ≤ Sln(X)` hold for every continuum `X`? -/
def NorthBayRimWeightLeSuslinianNumber : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsContinuum X → rimWeight X ≤ suslinianNumber X

/-- Rim-scattered locally connected continua are rim-metrizable [pearl-2007-open-problems-ii,
Ch. 65, Problem 5.8, p. 707; Type A (ZFC)]. Is every rim-scattered locally connected continuum
rim-metrizable? -/
def NorthBayRimScatteredLocallyConnectedContinuumRimMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsContinuum X → LocallyConnectedSpace X →
    IsRimProp (fun Y _ => ScatteredSpace Y) X →
    IsRimProp (fun Y _ => MetrizableSpace Y) X

/-- Basis of open `F_σ`-sets with metrizable boundaries in rim-metrizable locally connected
continua [pearl-2007-open-problems-ii, Ch. 65, Problem 5.9, p. 707; Type A (ZFC)]. Does every
rim-metrizable locally connected continuum admit a basis of open `F_σ`-sets whose boundaries are
metrizable? -/
def NorthBayRimMetrizableLocallyConnectedOpenFSigmaBasis : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsContinuum X → LocallyConnectedSpace X →
    IsRimProp (fun Y _ => MetrizableSpace Y) X →
    ∃ ℬ : Set (Set X), IsTopologicalBasis ℬ ∧
      ∀ U ∈ ℬ, MetrizableSpace ↥(frontier U) ∧
        ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = U

/-- Continuous images of rim-countable continua are rim-metrizable [pearl-2007-open-problems-ii,
Ch. 65, Problem 5.10, p. 707; Type A (ZFC)]. Is every Hausdorff continuous image of a
rim-countable continuum rim-metrizable? -/
def NorthBayContinuousImageRimCountableContinuumRimMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsContinuum X → T2Space Y → IsRimProp (fun Z _ => Countable Z) X →
    ∀ f : X → Y, Continuous f → Surjective f →
      IsRimProp (fun Z _ => MetrizableSpace Z) Y

/-- Coincidence of `dim`, `ind`, and `Ind` for locally connected rim-metrizable continua
[pearl-2007-open-problems-ii, Ch. 65, Problem 5.11, p. 707; Type A (ZFC)]. Do `dim`, `ind`, and
`Ind` coincide for every locally connected rim-metrizable continuum? -/
def NorthBayRimMetrizableLocallyConnectedContinuumDimCoincidence : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsContinuum X → LocallyConnectedSpace X →
    IsRimProp (fun Z _ => MetrizableSpace Z) X →
    (∀ n : ℕ, CoveringDimLe n X ↔ SmallInductiveDimLe n X) ∧
    (∀ n : ℕ, SmallInductiveDimLe n X ↔ LargeInductiveDimLe n X)

/-! ## Chapter 66: Kozlov, Reznichenko & Sipacheva — Moscow Questions on Topological Algebra -/

/-- Complete metric space embeddable in a zero-dimensional metrizable group
[pearl-2007-open-problems-ii, Ch. 66, Question 1.6, p. 713; Type A (ZFC)]. If a completely
metrizable space `X` embeds into a metrizable Hausdorff topological group `G` with `ind(G) = 0`,
must `X` be strongly zero-dimensional (`dim(X) = 0`)? -/
def MoscowCompleteMetricInZeroDimMetricGroupStronglyZeroDim : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G],
    IsCompletelyMetrizableSpace X → IsTopologicalGroup G → T2Space G →
    MetrizableSpace G → SmallInductiveDimLe 0 G →
    (∃ e : X → G, IsEmbedding e) → CoveringDimLe 0 X

/-- Metrizable topological group with `ind(G) = 0` and arbitrarily large `dim(G)`
[pearl-2007-open-problems-ii, Ch. 66, Question 1.8, p. 713; Type A (ZFC)]. For every `n ≥ 2`, does
there exist a metrizable Hausdorff topological group `G` with `ind(G) = 0` and `dim(G) = n`? -/
def MoscowMetricGroupIndZeroArbitraryDim : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ MetrizableSpace G ∧
      SmallInductiveDimLe 0 G ∧ CoveringDimLe n G ∧ ¬ CoveringDimLe (n - 1) G

/-- Algebraically homogeneous space with countable network and `ind ≠ dim`
[pearl-2007-open-problems-ii, Ch. 66, Question 1.10, p. 713; Type A (ZFC)]. Does there exist a
regular `T₁` algebraically homogeneous space `X = G / H` with a countable network whose small
inductive and covering dimensions disagree? -/
def MoscowAlgebraicallyHomogeneousCountableNetworkIndNeqDim : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    RegularSpace X ∧ T1Space X ∧ HasCountableNetwork X ∧
    (∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (H : Subgroup G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsClosed (H : Set G) ∧
      ∃ q : G → X, Continuous q ∧ IsOpenMap q ∧ Surjective q ∧
        ∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) ∧
    (CozeroCoveringDimLe n X ∧ ¬ SmallInductiveDimLe n X ∨
     SmallInductiveDimLe n X ∧ ¬ CozeroCoveringDimLe n X)

/-- Topologically homogeneous space with countable network and `ind ≠ dim`
[pearl-2007-open-problems-ii, Ch. 66, Question 1.10, p. 713; Type A (ZFC)]. Does there exist a
regular `T₁` topologically homogeneous space `X` with a countable network whose small inductive
and covering dimensions disagree? -/
def MoscowHomogeneousCountableNetworkIndNeqDim : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    RegularSpace X ∧ T1Space X ∧ HasCountableNetwork X ∧ IsHomogeneousSpace X ∧
    (CozeroCoveringDimLe n X ∧ ¬ SmallInductiveDimLe n X ∨
     SmallInductiveDimLe n X ∧ ¬ CozeroCoveringDimLe n X)

/-- Wage-type product dimension counterexample for arbitrary Hausdorff topological groups
[pearl-2007-open-problems-ii, Ch. 66, Question 1.11, p. 714; Type A (ZFC)]. Do there exist
Hausdorff topological groups `G` and `H` with `dim(G × H) > dim(G) + dim(H)`? -/
def MoscowTopologicalGroupProductDimExceedsSum : Prop :=
  ∃ (G H : Type) (_ : Group G) (_ : Group H)
    (_ : TopologicalSpace G) (_ : TopologicalSpace H) (m n : ℕ),
    IsTopologicalGroup G ∧ T2Space G ∧ IsTopologicalGroup H ∧ T2Space H ∧
    CozeroCoveringDimLe m G ∧ CozeroCoveringDimLe n H ∧
    ¬ CozeroCoveringDimLe (m + n) (G × H)

/-- Prescribed power dimensions `dim(X^j) = l_j` with normal `X^m` [pearl-2007-open-problems-ii,
Ch. 66, Question 1.12, p. 714; Type A (ZFC)]. For every nondecreasing finite sequence
`l₁ ≤ l₂ ≤ ... ≤ l_m` of nonnegative integers, does there exist a Tychonoff space `X` such that
`X^m` is normal and `dim(X^j) = l_j` for all `1 ≤ j ≤ m`? -/
def MoscowPrescribedPowerDimensionsNormalPower : Prop :=
  ∀ (m : ℕ) (l : Fin m → ℕ), 1 ≤ m → Monotone l →
    ∃ (X : Type) (_ : TopologicalSpace X),
      T35Space X ∧ NormalSpace (Fin m → X) ∧
      ∀ j : Fin m,
        CozeroCoveringDimLe (l j) (Fin (j.val + 1) → X) ∧
        (0 < l j → ¬ CozeroCoveringDimLe (l j - 1) (Fin (j.val + 1) → X))

/-- Unbounded product dimension gap with a metrizable factor (Tsuda)
[pearl-2007-open-problems-ii, Ch. 66, Question 1.13, p. 714; Type A (ZFC)]. For every `k ≥ 1`, do
there exist a metrizable space `M` and a Tychonoff space `Y` with finite covering dimensions such
that `dim(M × Y) ≥ dim(M) + dim(Y) + k`? -/
def MoscowMetricFactorProductDimUnboundedGap : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    ∃ (M Y : Type) (_ : TopologicalSpace M) (_ : TopologicalSpace Y) (m n : ℕ),
      MetrizableSpace M ∧ T35Space Y ∧
      CoveringDimLe m M ∧ CozeroCoveringDimLe n Y ∧
      ¬ CozeroCoveringDimLe (m + n + k - 1) (M × Y)

/-- Product dimension inequality for pseudocompact spaces (Pasynkov)
[pearl-2007-open-problems-ii, Ch. 66, Question 1.14, p. 714; Type A (ZFC)]. Does
`dim(X × Y) ≤ dim(X) + dim(Y)` hold for all pseudocompact Tychonoff spaces `X` and `Y`? -/
def MoscowPseudocompactProductDimSubadditive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (m n : ℕ),
    T35Space X → T35Space Y → PseudocompactSpace X → PseudocompactSpace Y →
    CozeroCoveringDimLe m X → CozeroCoveringDimLe n Y →
    CozeroCoveringDimLe (m + n) (X × Y)

/-- Product dimension inequality for countably compact spaces [pearl-2007-open-problems-ii,
Ch. 66, Question 1.14, p. 714; Type A (ZFC)]. Does `dim(X × Y) ≤ dim(X) + dim(Y)` hold for all
countably compact Tychonoff spaces `X` and `Y`? -/
def MoscowCountablyCompactProductDimSubadditive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (m n : ℕ),
    T35Space X → T35Space Y → CountablyCompactSpace X → CountablyCompactSpace Y →
    CozeroCoveringDimLe m X → CozeroCoveringDimLe n Y →
    CozeroCoveringDimLe (m + n) (X × Y)

/-- Dimension inequality for locally trivial bundles with compact fiber
[pearl-2007-open-problems-ii, Ch. 66, Question 1.16, p. 715; Type A (ZFC)]. If `p : Y → X` is a
locally trivial bundle between Tychonoff spaces with compact Hausdorff fiber `F`, must
`dim(Y) ≤ dim(X) + dim(F)`? -/
def MoscowLocallyTrivialBundleCompactFiberDimSubadditive : Prop :=
  ∀ (X Y F : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace F] (m n : ℕ),
    T35Space X → T35Space Y → CompactSpace F → T2Space F →
    CozeroCoveringDimLe m X → CoveringDimLe n F →
    ∀ p : Y → X, Continuous p →
      (∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
        ∃ h : ↥(p ⁻¹' U) ≃ₜ ↥U × F, ∀ y : ↥(p ⁻¹' U), (h y).1.val = p y.val) →
      CozeroCoveringDimLe (m + n) Y

/-- Zero-dimensional metrizable space admitting a metric with zero-dimensional value set
[pearl-2007-open-problems-ii, Ch. 66, Question 1.17(a), p. 715; Type A (ZFC)]. Does every
metrizable space with `ind(X) = 0` admit a compatible metric whose set of values is
zero-dimensional? -/
def MoscowZeroDimMetricSpaceZeroDimDistanceSet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X → SmallInductiveDimLe 0 X →
    ∃ d : X → X → ℝ,
      (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧ (∀ x y, d x y = d y x) ∧
      (∀ x y z, d x z ≤ d x y + d y z) ∧
      (∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y : X | d x y < ε} ⊆ U) ∧
      SmallInductiveDimLe 0 ↥(range (fun p : X × X => d p.1 p.2))

/-- Zero-dimensional metrizable space admitting a rational-valued metric
[pearl-2007-open-problems-ii, Ch. 66, Question 1.17(b), p. 715; Type A (ZFC)]. Does every
metrizable space with `ind(X) = 0` admit a compatible metric taking only rational values? -/
def MoscowZeroDimMetricSpaceRationalDistanceSet : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X → SmallInductiveDimLe 0 X →
    ∃ d : X → X → ℝ,
      (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧ (∀ x y, d x y = d y x) ∧
      (∀ x y z, d x z ≤ d x y + d y z) ∧
      (∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y : X | d x y < ε} ⊆ U) ∧
      ∀ x y : X, ∃ q : ℚ, d x y = (q : ℝ)

/-- ZFC space whose finite powers are collectionwise normal yet free topological group is not
normal [pearl-2007-open-problems-ii, Ch. 66, Question 1.20, p. 715; Type A (ZFC)]. Does there
exist in ZFC a Tychonoff space `X` all of whose finite powers are collectionwise normal yet whose
Markov free topological group `F(X)` is not normal? -/
def MoscowZfcPowersCollectionwiseNormalFreeGroupNotNormal : Prop :=
  ∃ (X F : Type) (_ : TopologicalSpace X) (_ : Group F) (_ : TopologicalSpace F),
    T35Space X ∧ (∀ n : ℕ, IsCollectionwiseNormal (Fin n → X)) ∧
    IsMarkovFreeTopGroup X F ∧ ¬ NormalSpace F

/-- Every `M`-closed subspace of a topological group is retral [pearl-2007-open-problems-ii,
Ch. 66, Question 2.7(ii), p. 720; Type A (ZFC)]. If a nonempty subset `X` of a Hausdorff
topological group `G` is closed under `x * y⁻¹ * z`, must `X` be a continuous retract of some
Hausdorff topological group? -/
def MoscowMClosedInGroupIsRetractOfGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    ∀ X : Set G, X.Nonempty → (∀ x ∈ X, ∀ y ∈ X, ∀ z ∈ X, x * y⁻¹ * z ∈ X) →
      ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H),
        IsTopologicalGroup H ∧ T2Space H ∧
        ∃ (i : ↥X → H) (r : H → ↥X), Continuous i ∧ Continuous r ∧ ∀ x : ↥X, r (i x) = x

/-- Every countable Mal'tsev space is retral [pearl-2007-open-problems-ii, Ch. 66, Question 2.10,
p. 720; Type A (ZFC)]. Is every nonempty countable Tychonoff Mal'tsev space a continuous retract
of some Hausdorff topological group? -/
def MoscowCountableMaltsevSpaceIsRetral : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → Countable X → T35Space X → IsMaltsevSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧
      ∃ (i : X → G) (r : G → X), Continuous i ∧ Continuous r ∧ ∀ x : X, r (i x) = x

/-- Every separable metrizable Mal'tsev space is retral [pearl-2007-open-problems-ii, Ch. 66,
Question 2.10, p. 720; Type A (ZFC)]. Is every nonempty separable metrizable Mal'tsev space a
continuous retract of some Hausdorff topological group? -/
def MoscowSeparableMetrizableMaltsevSpaceIsRetral : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → SeparableSpace X → MetrizableSpace X → IsMaltsevSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧
      ∃ (i : X → G) (r : G → X), Continuous i ∧ Continuous r ∧ ∀ x : X, r (i x) = x

/-- Every Lindelöf `Σ` Mal'tsev space is retral [pearl-2007-open-problems-ii, Ch. 66,
Question 2.10, p. 720; Type A (ZFC)]. Is every nonempty Lindelöf `Σ`-space that is Mal'tsev a
continuous retract of some Hausdorff topological group? -/
def MoscowLindelofSigmaMaltsevSpaceIsRetral : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → IsLindelofSigmaSpace X → IsMaltsevSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧
      ∃ (i : X → G) (r : G → X), Continuous i ∧ Continuous r ∧ ∀ x : X, r (i x) = x

/-- Reznichenko's problem: weight of a compact convex set equals the weight of its extreme points
[pearl-2007-open-problems-ii, Ch. 66, Question 3.1(a), p. 721; Type A (ZFC)]. For every compact
convex subset `K` of a Hausdorff locally convex topological vector space, does `w(K) = w(E(K))`?
-/
def MoscowConvexCompactWeightEqualsExtremePointsWeight : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V],
    IsLocallyConvexRealTVS V → ∀ K : Set V, IsCompact K → IsConvexSet K →
      max ℵ₀ (topWeight ↥K) = max ℵ₀ (topWeight ↥(extremePoints K))

/-- Weight equals hereditary Lindelöf degree for compact convex sets [pearl-2007-open-problems-ii,
Ch. 66, Question 3.1(b), p. 721; Type A (ZFC)]. For every infinite compact convex subset `K` of a
Hausdorff locally convex topological vector space, does `w(K) = hL(K)`? -/
def MoscowConvexCompactWeightEqualsHereditaryLindelof : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V],
    IsLocallyConvexRealTVS V → ∀ K : Set V, IsCompact K → IsConvexSet K → K.Infinite →
      topWeight ↥K = topHereditaryLindelof ↥K

/-- Separable compact subspaces of `A_p^X(K)` when `X^ω` is Lindelöf
[pearl-2007-open-problems-ii, Ch. 66, Question 3.2, p. 722; Type A (ZFC)]. Let `K` be a compact
convex subset of a Hausdorff locally convex TVS and `E(K) ⊆ X ⊆ K` with `X^ℕ` Lindelöf. Must
every separable compact subspace of `A_p^X(K)` be metrizable? -/
def MoscowAffineFunctionSpaceCompactSeparableMetrizable : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V],
    IsLocallyConvexRealTVS V → ∀ K X : Set V,
      IsCompact K → IsConvexSet K → extremePoints K ⊆ X → (hXK : X ⊆ K) →
      LindelofSpace (ℕ → ↥X) →
      let AX : Set (↥X → ℝ) :=
        {f | ∃ g : ↥K → ℝ, IsContinuousAffineOn K g ∧ ∀ x : ↥X, f x = g ⟨x.val, hXK x.property⟩}
      ∀ Z : Set ↥AX, IsCompact Z → SeparableSpace ↥Z → MetrizableSpace ↥Z

/-- Compact `ℵ₀`-monolithic subspaces of `A_p^{E(K)}(K)` are Eberlein compact
[pearl-2007-open-problems-ii, Ch. 66, Question 3.3, p. 722; Type A (ZFC)]. If `K` is a compact
convex subset of a Hausdorff locally convex TVS with `E(K)` Lindelöf and `Z` is a compact
`ℵ₀`-monolithic subspace of `A_p^{E(K)}(K)`, must `Z` be Eberlein compact? -/
def MoscowAffineFunctionSpaceMonolithicCompactIsEberlein : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V],
    IsLocallyConvexRealTVS V → ∀ K : Set V,
      IsCompact K → IsConvexSet K → LindelofSpace ↥(extremePoints K) →
      let AE : Set (↥(extremePoints K) → ℝ) :=
        {f | ∃ g : ↥K → ℝ, IsContinuousAffineOn K g ∧
          ∀ x : ↥(extremePoints K), f x = g ⟨x.val, x.property.left⟩}
      ∀ Z : Set ↥AE, IsCompact Z →
        (∀ A : Set ↥Z, A.Countable → HasCountableNetwork ↥(closure A)) →
        EberleinCompactSpace ↥Z

/-- Stratifiability of `C_k(K \ X)` for a lambda-space `X ⊆ K` [pearl-2007-open-problems-ii,
Ch. 66, Question 4.1, p. 722; Type A (ZFC)]. If `K` is compact metrizable and `X ⊆ K` is a
lambda-space (every countable subset of `X` is `G_δ` in `X`), must `C_k(K \ X)` be stratifiable? -/
def MoscowCkComplementOfLambdaSpaceStratifiable : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → MetrizableSpace K →
    ∀ X : Set K, (∀ C : Set ↥X, C.Countable → IsGδ C) →
      IsStratifiableSpace C(↥(Xᶜ), ℝ)

/-- Finite productivity of `C_k`-stratifiability [pearl-2007-open-problems-ii, Ch. 66,
Question 4.2(a), p. 722; Type A (ZFC)]. If `X` and `Y` are separable metrizable spaces with
stratifiable `C_k(X)` and `C_k(Y)`, must `C_k(X × Y)` be stratifiable? -/
def MoscowCkStratifiableFinitelyProductive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    SeparableSpace X → MetrizableSpace X → SeparableSpace Y → MetrizableSpace Y →
    IsStratifiableSpace C(X, ℝ) → IsStratifiableSpace C(Y, ℝ) →
    IsStratifiableSpace C(X × Y, ℝ)

/-- Product of a `C_k`-stratifiable space with a Polish space [pearl-2007-open-problems-ii,
Ch. 66, Question 4.2(b), p. 722; Type A (ZFC)]. If `X` is separable metrizable with `C_k(X)`
stratifiable and `P` is Polish, must `C_k(X × P)` be stratifiable? -/
def MoscowCkStratifiableTimesPolish : Prop :=
  ∀ (X P : Type) [TopologicalSpace X] [TopologicalSpace P],
    SeparableSpace X → MetrizableSpace X → PolishSpace P →
    IsStratifiableSpace C(X, ℝ) → IsStratifiableSpace C(X × P, ℝ)

/-- Smirnov–Stoyanov conjecture on compact `G`-extensions [pearl-2007-open-problems-ii, Ch. 66,
Section 5, p. 723; Type A (ZFC)]. If a locally compact Hausdorff group `G` acts continuously on a
Tychonoff space `X` whose semilattice `K_G(X)` of compact Hausdorff `G`-extensions has a least
element (equivalently, is a complete lattice), must `X` be locally compact? -/
def MoscowSmirnovStoyanovLocallyCompactGroupLatticeExtension : Prop :=
  ∀ (G X : Type) [Group G] [TopologicalSpace G] [TopologicalSpace X],
    IsTopologicalGroup G → T2Space G → LocallyCompactSpace G → T35Space X →
    ∀ act : G × X → X, Continuous act → (∀ x, act (1, x) = x) →
      (∀ g h x, act (g * h, x) = act (g, act (h, x))) →
      (∃ (Y₀ : Type) (_ : TopologicalSpace Y₀) (i₀ : X → Y₀) (act₀ : G × Y₀ → Y₀),
        CompactSpace Y₀ ∧ T2Space Y₀ ∧ IsEmbedding i₀ ∧ Dense (range i₀) ∧
        Continuous act₀ ∧ (∀ y, act₀ (1, y) = y) ∧
        (∀ g h y, act₀ (g * h, y) = act₀ (g, act₀ (h, y))) ∧
        (∀ g x, act₀ (g, i₀ x) = i₀ (act (g, x))) ∧
        ∀ (Y : Type) [TopologicalSpace Y] (i : X → Y) (actY : G × Y → Y),
          CompactSpace Y → T2Space Y → IsEmbedding i → Dense (range i) →
          Continuous actY → (∀ y, actY (1, y) = y) →
          (∀ g h y, actY (g * h, y) = actY (g, actY (h, y))) →
          (∀ g x, actY (g, i x) = i (act (g, x))) →
          ∃ φ : Y → Y₀, Continuous φ ∧ (∀ x, φ (i x) = i₀ x) ∧
            ∀ g y, φ (actY (g, y)) = act₀ (g, φ y)) →
      LocallyCompactSpace X

/-! ## Chapter 67: Kulesza, Levy & Matveev — George Mason University -/

/-- Connectedness of the weak P-points of `[0, ∞)*` [pearl-2007-open-problems-ii, Ch. 67,
Question 5(a), p. 728; Type A (ZFC)]. Is the subspace of weak P-points of the Stone–Čech
remainder `β[0, ∞) \ [0, ∞)` connected? -/
def GeorgeMasonWeakPPointsRayRemainderConnected : Prop :=
  let R := {p : StoneCech (Set.Ici (0 : ℝ)) //
    p ∉ range (stoneCechUnit : Set.Ici (0 : ℝ) → StoneCech (Set.Ici (0 : ℝ)))}
  ConnectedSpace ↥{p : R | IsWeakPPoint p}

/-- Connectedness of the weak P-points of `(ℝ^n)*` for `n ≥ 2` [pearl-2007-open-problems-ii,
Ch. 67, Question 5(b), p. 728; Type A (ZFC)]. For every integer `n ≥ 2`, is the subspace of weak
P-points of the Stone–Čech remainder `β(ℝ^n) \ ℝ^n` connected? -/
def GeorgeMasonWeakPPointsEuclideanRemainderConnected : Prop :=
  ∀ n : ℕ, 2 ≤ n →
    let R := {p : StoneCech (Fin n → ℝ) //
      p ∉ range (stoneCechUnit : (Fin n → ℝ) → StoneCech (Fin n → ℝ))}
    ConnectedSpace ↥{p : R | IsWeakPPoint p}

/-- Closed subsets of `ℝ^κ` with Lindelöf projections onto `≤ 𝔠` factors (Levy)
[pearl-2007-open-problems-ii, Ch. 67, Question 6, p. 729; Type A (ZFC)]. If `X` is a closed
subset of `ℝ^κ` whose projection onto every subproduct of at most `𝔠` coordinates is Lindelöf,
must `X` be Lindelöf? -/
def GeorgeMasonClosedInRealPowerProjectionsLindelof : Prop :=
  ∀ (κ : Type) (X : Set (κ → ℝ)), IsClosed X →
    (∀ S : Set κ, #S ≤ 𝔠 →
      LindelofSpace ↥(range (fun x : ↥X => fun i : ↥S => x.val i.val))) →
    LindelofSpace ↥X

/-- Arhangel'skii–Okunev–Mrówka image-realcompactness problem [pearl-2007-open-problems-ii,
Ch. 67, p. 728; Type A (ZFC)]. Must every Tychonoff space all of whose continuous Tychonoff
images are realcompact be Lindelöf? -/
def GeorgeMasonImageRealcompactImpliesLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ (Y : Type) [TopologicalSpace Y], T35Space Y →
      ∀ f : X → Y, Continuous f → Surjective f → IsRealcompactSpace Y) →
    LindelofSpace X

/-- Hausdorff inversely compact spaces are compact (Matveev) [pearl-2007-open-problems-ii,
Ch. 67, Question 7(a), p. 729; Type A (ZFC)]. Is every Hausdorff inversely compact space
compact? -/
def GeorgeMasonHausdorffInverselyCompactIsCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → IsInverselyCompact X → CompactSpace X

/-- Tychonoff inversely compact spaces are compact (Matveev) [pearl-2007-open-problems-ii,
Ch. 67, Question 7(b), p. 729; Type A (ZFC)]. Is every Tychonoff inversely compact space
compact? -/
def GeorgeMasonTychonoffInverselyCompactIsCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsInverselyCompact X → CompactSpace X

/-- Basic homogeneity of topological vector spaces (Matveev–Shkarin)
[pearl-2007-open-problems-ii, Ch. 67, Question 9, p. 730; Type A (ZFC)]. Is every Hausdorff real
topological vector space basically homogeneous (admits a basis of mutually homeomorphic open sets
under autohomeomorphisms of the space)? -/
def GeorgeMasonTopologicalVectorSpaceBasicallyHomogeneous : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℝ V] [TopologicalSpace V], IsRealTVS V →
    ∃ ℬ : Set (Set V), IsTopologicalBasis ℬ ∧
      ∀ U ∈ ℬ, ∀ W ∈ ℬ, ∃ h : V ≃ₜ V, h '' U = W

/-! ## Chapter 68: Shou Lin — Generalized Metrizable Spaces -/

/-- Quotient `π`-images of metric spaces as sequence-covering `π`-images
[pearl-2007-open-problems-ii, Ch. 68, Question 1, p. 732; Type A (ZFC)]. Is every Hausdorff
quotient `π`-image of a metric space also a sequence-covering `π`-image of some metric space? -/
def LinQuotientPiImageIsSequenceCoveringPiImage : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], T2Space Y →
    (∃ (X : Type) (_ : MetricSpace X) (f : X → Y), Topology.IsQuotientMap f ∧ IsPiMap f) →
    ∃ (X' : Type) (_ : MetricSpace X') (g : X' → Y), IsSequenceCoveringMap g ∧ IsPiMap g

/-- Regular quotient compact images of metric spaces as compact-covering compact images
[pearl-2007-open-problems-ii, Ch. 68, Question 2(a), p. 732; Type A (ZFC)]. Must every regular
Hausdorff quotient compact image of a metrizable space be a compact-covering compact image of a
metrizable space? -/
def LinRegularQuotientCompactImageIsCompactCoveringCompact : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], RegularSpace Y → T2Space Y →
    (∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      MetrizableSpace X ∧ Topology.IsQuotientMap f ∧ ∀ y : Y, IsCompact (f ⁻¹' {y})) →
    ∃ (X' : Type) (_ : TopologicalSpace X') (g : X' → Y),
      MetrizableSpace X' ∧ IsCompactCoveringMap g ∧ ∀ y : Y, IsCompact (g ⁻¹' {y})

/-- Regular quotient compact images of metric spaces as compact-covering `s`-images
[pearl-2007-open-problems-ii, Ch. 68, Question 2(b), p. 732; Type A (ZFC)]. Must every regular
Hausdorff quotient compact image of a metrizable space be a compact-covering `s`-image of a
metrizable space? -/
def LinRegularQuotientCompactImageIsCompactCoveringSImage : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], RegularSpace Y → T2Space Y →
    (∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      MetrizableSpace X ∧ Topology.IsQuotientMap f ∧ ∀ y : Y, IsCompact (f ⁻¹' {y})) →
    ∃ (X' : Type) (_ : TopologicalSpace X') (g : X' → Y),
      MetrizableSpace X' ∧ IsCompactCoveringMap g ∧ ∀ y : Y, SeparableSpace ↥(g ⁻¹' {y})

/-- Point-regular `cs*`-networks and sequence-covering compact images [pearl-2007-open-problems-ii,
Ch. 68, Question 4, p. 732; Type A (ZFC)]. Is every Hausdorff space with a point-regular
`cs*`-network a sequence-covering compact image of a metrizable space? -/
def LinPointRegularCsStarNetworkSequenceCoveringCompactImage : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], T2Space Y →
    (∃ P : Set (Set Y), IsPointRegularFamily P ∧ IsCsStarNetwork P) →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      MetrizableSpace X ∧ IsSequenceCoveringMap f ∧ ∀ y : Y, IsCompact (f ⁻¹' {y})

/-- Connected `k`-spaces as quotient images of connected paracompact locally compact spaces
[pearl-2007-open-problems-ii, Ch. 68, Question 5, p. 733; Type A (ZFC)]. Is every connected
Hausdorff `k`-space a quotient image of a connected paracompact locally compact Hausdorff
space? -/
def LinConnectedKSpaceQuotientConnectedParacompactLocallyCompact : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], T2Space Y → ConnectedSpace Y → IsKSpace Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      T2Space X ∧ ConnectedSpace X ∧ ParacompactSpace X ∧ LocallyCompactSpace X ∧
      Topology.IsQuotientMap f

/-- Lašnev-type theorem for perfect preimages of normal semi-stratifiable spaces
[pearl-2007-open-problems-ii, Ch. 68, Question 7, p. 733; Type A (ZFC)]. If `X` is a Hausdorff
perfect preimage of a normal Hausdorff semi-stratifiable space and `f : X → Y` is a closed
continuous surjection onto a Hausdorff space `Y`, must `f⁻¹(y)` be compact for all `y` outside a
`σ`-closed discrete subset of `Y`? -/
def LinPerfectPreimageNormalSemiStratifiableLasnev : Prop :=
  ∀ (X Z Y : Type) [TopologicalSpace X] [TopologicalSpace Z] [TopologicalSpace Y],
    T2Space X → NormalSpace Z → T2Space Z → IsSemiStratifiable Z → T2Space Y →
    (∃ p : X → Z, IsPerfectMap p) →
    ∀ f : X → Y, Continuous f → IsClosedMap f → Surjective f →
      ∃ D : ℕ → Set Y, (∀ n, IsClosed (D n) ∧ IsDiscrete (D n)) ∧
        ∀ y : Y, y ∉ ⋃ n, D n → IsCompact (f ⁻¹' {y})

/-- Lašnev-type theorem for closed images of `Σ*`-spaces [pearl-2007-open-problems-ii, Ch. 68,
Question 8, p. 734; Type A (ZFC)]. If `X` is a Hausdorff `Σ*`-space and `f : X → Y` is a closed
continuous surjection onto a Hausdorff space `Y`, must `f⁻¹(y)` be `ℵ₁`-compact (every closed
discrete subset is countable) for all `y` outside a `σ`-closed discrete subset of `Y`? -/
def LinSigmaStarSpaceClosedImageLasnev : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T2Space X → IsNagamiSigmaStarSpace X → T2Space Y →
    ∀ f : X → Y, Continuous f → IsClosedMap f → Surjective f →
      ∃ D : ℕ → Set Y, (∀ n, IsClosed (D n) ∧ IsDiscrete (D n)) ∧
        ∀ y : Y, y ∉ ⋃ n, D n →
          ∀ E : Set ↥(f ⁻¹' {y}), IsClosed E → IsDiscrete E → E.Countable

/-- `σ`-discrete quasi-`(mod k)`-networks in `Σ`-spaces [pearl-2007-open-problems-ii, Ch. 68,
Question 9, p. 734; Type A (ZFC)]. Does every Hausdorff `Σ`-space admit a `σ`-discrete closed
quasi-`(mod k)`-network? -/
def LinSigmaSpaceHasSigmaDiscreteQuasiModKNetwork : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → IsNagamiSigmaSpace X →
    ∃ P : ℕ → Set (Set X),
      (∀ n, (∀ A ∈ P n, IsClosed A) ∧ IsDiscreteFamily (fun A : P n => A.val)) ∧
      IsQuasiModKNetwork (⋃ n, P n)

/-- Product with `[0, 1]` and strong `Σ*`-spaces [pearl-2007-open-problems-ii, Ch. 68,
Question 10, p. 734; Type A (ZFC)]. If `X × [0, 1]` is a strong `Σ*`-space (for Hausdorff `X`),
must `X` be a strong `Σ`-space? -/
def LinProductIntervalStrongSigmaStarImpliesStrongSigma : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X →
    IsStrongNagamiSigmaStarSpace (X × unitInterval) → IsStrongNagamiSigmaSpace X

/-- Open compact images of `ℵ₀`-spaces [pearl-2007-open-problems-ii, Ch. 68, Question 11,
p. 734; Type A (ZFC)]. Is every regular Hausdorff image of an `ℵ₀`-space under an open compact
continuous surjection again an `ℵ₀`-space? -/
def LinOpenCompactImageAlephZeroSpaceIsAlephZero : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsAlephZeroSpace X → RegularSpace Y → T2Space Y →
    ∀ f : X → Y, Continuous f → IsOpenMap f → Surjective f →
      (∀ y : Y, IsCompact (f ⁻¹' {y})) → IsAlephZeroSpace Y

/-- Regular `k`-spaces with a `σ`-CF quasi-base are metrizable [pearl-2007-open-problems-ii,
Ch. 68, Question 13, p. 735; Type A (ZFC)]. Is every regular Hausdorff `k`-space admitting a
`σ`-CF quasi-base metrizable? -/
def LinRegularKSpaceSigmaCfQuasiBaseMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T2Space X → IsKSpace X →
    (∃ P : ℕ → Set (Set X), (∀ n, IsCfFamily (P n)) ∧ IsQuasiBase (⋃ n, P n)) →
    MetrizableSpace X

/-! ## Chapter 70: Lajos Soukup — Cardinal Sequences and Universal Spaces -/

/-- Simultaneous `C_κ(δ) = D_κ(δ)` for all `δ < κ⁺⁺` under GCH for a fixed regular `κ`
[pearl-2007-open-problems-ii, Ch. 70, Problem 1, p. 744; Type C (Consistency)]. For an
uncountable regular cardinal `κ`, is it consistent with GCH that every sequence in `D_κ(δ)` is
realized by a locally compact scattered Hausdorff space for all `δ < κ⁺⁺` simultaneously? -/
def SoukupRegularCardinalAllSeqEqualDClassUnderGch : Prop :=
  (∀ μ : Cardinal.{0}, ℵ₀ ≤ μ → (2 : Cardinal.{0}) ^ μ = Order.succ μ) ∧
  ∀ κ : Cardinal.{0}, ℵ₀ < κ → (Cardinal.ord κ).cof = κ →
    ∀ δ : Ordinal.{0}, 0 < δ → δ < Cardinal.ord (Order.succ (Order.succ κ)) →
      ∀ s : Set.Iio δ → Cardinal.{0}, IsSoukupDClassSeq κ δ s → IsLcsRealizableSeq δ s

/-- Does GCH imply `C_κ(δ) = D_κ(δ)` for every uncountable regular `κ` and `δ < κ⁺⁺`?
[pearl-2007-open-problems-ii, Ch. 70, Problem 2, p. 745; Type B (Conditional)]. Assuming GCH,
does every sequence in `D_κ(δ)` arise as the cardinal sequence of a locally compact scattered
Hausdorff space for every uncountable regular cardinal `κ` and every `0 < δ < κ⁺⁺`? -/
def SoukupGchImpliesAllRegularCardinalSeqEqualDClass : Prop :=
  (∀ μ : Cardinal.{0}, ℵ₀ ≤ μ → (2 : Cardinal.{0}) ^ μ = Order.succ μ) →
  ∀ κ : Cardinal.{0}, ℵ₀ < κ → (Cardinal.ord κ).cof = κ →
    ∀ δ : Ordinal.{0}, 0 < δ → δ < Cardinal.ord (Order.succ (Order.succ κ)) →
      ∀ s : Set.Iio δ → Cardinal.{0}, IsSoukupDClassSeq κ δ s → IsLcsRealizableSeq δ s

/-- Maximal cardinal sequence class at height `ω₂` when `⟨ω⟩_{ω₂} ∈ C_ω(ω₂)` and `2^{ℵ₀} = ℵ₂`
[pearl-2007-open-problems-ii, Ch. 70, Problem 5, p. 745; Type B (Conditional)]. Assuming
`2^{ℵ₀} = ℵ₂` and that the constant `ℵ₀`-valued sequence of length `ω₂` is realized by a locally
compact scattered Hausdorff space, must every sequence `s : ω₂ → {ℵ₀, ℵ₁, ℵ₂}` with `s(0) = ℵ₀`
be realized? -/
def SoukupConstantOmegaHeightOmegaTwoMaximalClass : Prop :=
  𝔠 = (Cardinal.aleph 2 : Cardinal.{0}) →
  IsLcsRealizableSeq (Ordinal.omega 2 : Ordinal.{0}) (fun _ => ℵ₀) →
  ∀ s : Set.Iio (Ordinal.omega 2 : Ordinal.{0}) → Cardinal.{0},
    (∀ h0 : (0 : Ordinal.{0}) < (Ordinal.omega 2 : Ordinal.{0}), s ⟨0, h0⟩ = ℵ₀) →
    (∀ β, s β = ℵ₀ ∨ s β = (Cardinal.aleph 1 : Cardinal.{0}) ∨
      s β = (Cardinal.aleph 2 : Cardinal.{0})) →
    IsLcsRealizableSeq (Ordinal.omega 2 : Ordinal.{0}) s

end TopologyByExample.OpenProblems.Opit2Ch57To70

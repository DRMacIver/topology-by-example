/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Operators.WedgeAt
public import Mathlib.Analysis.SpecialFunctions.Complex.Circle


/-!
# Open Problems from *Questions and Answers in General Topology*, Part Q (Batch 1, Vols. 28–30)

This module exhaustively formalizes 181 genuinely open pure-topology problems posed across the
21 articles of *Questions and Answers in General Topology* (QAGT), Part Q, Batch 1 (Vols. 28–30,
2010–2012), excluding all problems already in the existing 744-problem catalogue, all problems
resolved since publication, all algebraic-topology / manifold / choiceless-ZF problems, and all
open-ended characterization prompts:

* **V. V. Fedorchuk (2010, Vol. 28, Parts I–III)**: Dimensions `L-dim`, `K-Ind`, `L-Ind`,
  `tr-K-Ind`, `tr-L-Ind`, `L-wid`, and `tr-L-dim` modulo simplicial complexes and ANR-compacta;
  ordinary polyhedra, `efd-C`, `I-c`, `I-p`, `C`-spaces, selective-screenability games,
  dimension scales of compacta, and ZFC hereditarily normal compacta failing monotonicity of `dim`.
* **M. Sanchis (2010, Vol. 28)**: `b_f`- versus `b_r`-spaces and groups, bounded and `C`-compact
  subsets of Tychonoff spaces and paratopological groups, properties `(b)` and `(c)`, and
  Glicksberg-type Stone–Čech closure equalities for finite and infinite products.
* **K. Al-Zoubi (2010, Vol. 28)**: Closed-heredity of `αα`-paracompactness to `α`-closed subsets.
* **A. V. Arhangel'skii & S. L. Thompson (2010, Vol. 28)**: `n`-open and `n`-point cleavability
  over `ℝ`, pratriangles, and cleavability of compacta over the simple triod.
* **F. Lin & S. Lin (2010, Vol. 28)**: Inverse preservation of uniform bases at non-isolated
  points under open-closed finite-to-one maps and perfect maps with `G_δ`-diagonals.
* **M. Matveev (2010, Vol. 28)**: Pure atomicity of regular `σ`-finite Borel measures on
  projectively Rothberger Tychonoff spaces.
* **J. E. Porter (2010, Vol. 28)**: Monotonically dually countable spaces and countably
  monotonically D-spaces (character of GO-spaces/LOTS, Cantor set, Sorgenfrey line, irrationals,
  double arrow, lexicographic square, and D-space implications).
* **A. V. Arhangel'skii (2010, Vol. 28)**: Homogeneity of products of zero-dimensional compacta,
  universal homogeneous factors `B(τ)`, `A(τ) × Y`, `βω × Y`, `ω* × Y`, `(ω₁ + 1) × Y`, Peano
  continua, and universal closed-subspace products `F_τ` and `F_τ^{2^τ}`.
* **D. N. Georgiou & A. C. Megaritis (2011, Vol. 29, Parts I–II)**: Relative covering dimensions
  `dim(Q, X)` and `dim*(Q, X)` (Valuyeva's minimum-superspace question, universal pairs, and
  product theorems in metrizable spaces).
* **F. D. Tall (2011, Vol. 29)**: Productively Lindelöf, powerfully Lindelöf, Alster, Menger,
  Hurewicz, and Michael spaces; `ω₁`-length selection games and Lindelöf indestructibility;
  Lindelöf subspaces of size `ℵ₁`; and the Lindelöf degree of `G_δ`-modifications.
* **A. Illanes (2012, Vol. 30)**: Uniqueness and `C`-determinacy of hyperspaces `2^X`, `C(X)`,
  `C_n(X)`, and `F_n(X)` for smooth fans, dendrites, ray and real-line compactifications,
  indecomposable arc continua, chainable and circle-like continua, and the pseudo-arc.
* **I. Juhász & J. van Mill (2012, Vol. 30)**: Connectedly generated free ultrafilters on `T₂`,
  `T₃`, and countable `T₂` spaces.
* **V. Todorov & V. Valov (2012, Vol. 30)**: Alexandroff, Mazurkiewicz, and strong Cantor
  `𝒞`-manifolds for `WID`, `C`, covering dimension, and indecomposable continua.

Every auxiliary predicate is declared as a documented `abbrev` so that every `def` in this module
corresponds one-to-one with a curated open problem in the metadata catalogue.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.QagtPartQ1

/-! ### Auxiliary Predicates (`abbrev`) -/

/-- A compact metrizable space `L` is an *ANR-compactum* if it is nonempty and every continuous
map from a closed subset of a metrizable space into `L` extends to an open neighborhood. -/
abbrev IsANRCompact (L : Type) [TopologicalSpace L] : Prop :=
  Nonempty L ∧ CompactSpace L ∧ MetrizableSpace L ∧
    ∀ (Z : Type) [TopologicalSpace Z], MetrizableSpace Z →
      ∀ (A : Set Z), IsClosed A → ∀ f : ↥A → L, Continuous f →
        ∃ U : Set Z, IsOpen U ∧ A ⊆ U ∧
          ∃ g : ↥U → L, Continuous g ∧
            ∀ (a : Z) (ha : a ∈ A) (hu : a ∈ U), g ⟨a, hu⟩ = f ⟨a, ha⟩

/-- A finite abstract simplicial complex `K` on `n` vertices (`Fin n`), nonempty and closed
under taking subsets of faces. -/
abbrev IsSimplicialComplex (n : ℕ) (K : Set (Finset (Fin n))) : Prop :=
  0 < n ∧ (∀ i : Fin n, ({i} : Finset (Fin n)) ∈ K) ∧
    ∀ s ∈ K, ∀ t : Finset (Fin n), t ⊆ s → t ∈ K

/-- The geometric realization `|K| ⊆ ℝ^n` of a finite abstract simplicial complex `K` on `Fin n`. -/
abbrev GeomRealization {n : ℕ} (K : Set (Finset (Fin n))) : Set (Fin n → ℝ) :=
  {x : Fin n → ℝ | (∀ i, 0 ≤ x i) ∧ (Finset.univ.sum (fun i : Fin n => x i) = 1) ∧
    ∃ s ∈ K, ∀ i : Fin n, x i ≠ 0 → i ∈ s}

/-- A space `L` is a *compact polyhedron* if it is homeomorphic to the geometric realization of
some finite abstract simplicial complex. -/
abbrev IsCompactPolyhedron (L : Type) [TopologicalSpace L] : Prop :=
  ∃ (n : ℕ) (K : Set (Finset (Fin n))),
    IsSimplicialComplex n K ∧ Nonempty (L ≃ₜ ↥(GeomRealization K))

/-- The equivalence-generating relation defining the topological join `X ∗ Y`. -/
abbrev topJoinRel (X Y : Type) : (X × Y × unitInterval) → (X × Y × unitInterval) → Prop :=
  fun p q =>
    (p.2.2 = 0 ∧ q.2.2 = 0 ∧ p.1 = q.1) ∨
    (p.2.2 = 1 ∧ q.2.2 = 1 ∧ p.2.1 = q.2.1)

/-- The topological join `X ∗ Y` as a quotient of `X × Y × [0, 1]`. -/
abbrev TopJoin (X Y : Type) : Type :=
  Quot (topJoinRel X Y)

/-- Explicit quotient topology on the topological join `TopJoin X Y`. -/
abbrev topJoinTop {X Y : Type} (tX : TopologicalSpace X) (tY : TopologicalSpace Y) :
    TopologicalSpace (TopJoin X Y) :=
  TopologicalSpace.coinduced (Quot.mk (topJoinRel X Y))
    (@instTopologicalSpaceProd X (Y × unitInterval) tX
      (@instTopologicalSpaceProd Y unitInterval tY inferInstance))

/-- The unreduced topological suspension `Σ(X) = S⁰ ∗ X` of `X`. -/
abbrev TopSuspension (X : Type) : Type :=
  TopJoin Bool X

/-- Explicit topology on the topological suspension `TopSuspension X`. -/
abbrev topSuspensionTop {X : Type} (tX : TopologicalSpace X) :
    TopologicalSpace (TopSuspension X) :=
  topJoinTop inferInstance tX

/-- The `(n + 1)`-fold iterated topological join `L^{*(n+1)}` (`IteratedJoin 0 L = L`). -/
abbrev IteratedJoin : ℕ → Type → Type
  | 0, L => L
  | n + 1, L => TopJoin L (IteratedJoin n L)

/-- Explicit topology on the iterated topological join `IteratedJoin n L`. -/
abbrev iteratedJoinTop (L : Type) (tL : TopologicalSpace L) :
    (n : ℕ) → TopologicalSpace (IteratedJoin n L)
  | 0 => tL
  | n + 1 => topJoinTop tL (iteratedJoinTop L tL n)

/-- The topological join `L 0 ∗ L 1 ∗ ⋯ ∗ L k` of a finite `(k + 1)`-tuple of spaces. -/
abbrev JoinTuple : (k : ℕ) → (Fin (k + 1) → Type) → Type
  | 0, L => L 0
  | k + 1, L => TopJoin (L 0) (JoinTuple k (fun i => L i.succ))

/-- Explicit topology on the finite tuple join `JoinTuple k L`. -/
abbrev joinTupleTop :
    (k : ℕ) → (L : Fin (k + 1) → Type) → (∀ i, TopologicalSpace (L i)) →
      TopologicalSpace (JoinTuple k L)
  | 0, _, tL => tL 0
  | k + 1, L, tL => topJoinTop (tL 0) (joinTupleTop k (fun i => L i.succ) (fun i => tL i.succ))

/-- A space `X` is *contractible* if the identity map is homotopic to a constant map. -/
abbrev IsContractibleSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (x₀ : X) (H : X × unitInterval → X),
    Continuous H ∧ (∀ x, H (x, 0) = x) ∧ (∀ x, H (x, 1) = x₀)

/-- `L₁` is *homotopically dominated* by `L₂` (`L₁ ≤_h L₂`) if there exist continuous maps
`α : L₁ → L₂` and `β : L₂ → L₁` with `β ∘ α ≃ id`. -/
abbrev IsHomotopyDominated (L₁ L₂ : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] : Prop :=
  ∃ (α : L₁ → L₂) (β : L₂ → L₁) (H : L₁ × unitInterval → L₁),
    Continuous α ∧ Continuous β ∧ Continuous H ∧
    (∀ x, H (x, 0) = β (α x)) ∧ (∀ x, H (x, 1) = x)

/-- Mutual homotopy domination `L₁ ≅ L₂` (Fedorchuk, Def. 3.1). -/
abbrev IsHomotopyEquivDom (L₁ L₂ : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] : Prop :=
  IsHomotopyDominated L₁ L₂ ∧ IsHomotopyDominated L₂ L₁

/-- `L` is an *absolute extensor* for `X` (`L ∈ AE(X)`): every continuous map from a closed subset
of `X` into `L` extends continuously to `X`. -/
abbrev IsAbsExtensor (X : Type) [TopologicalSpace X] (L : Type) [TopologicalSpace L] : Prop :=
  ∀ (F : Set X), IsClosed F → ∀ f : ↥F → L, Continuous f →
    ∃ g : X → L, Continuous g ∧ ∀ x : ↥F, g x.val = f x

/-- Extension-theory preorder `ext(L₁) ≤ ext(L₂)`: every compact metrizable space with
`L₁ ∈ AE(X)` also satisfies `L₂ ∈ AE(X)`. -/
abbrev ExtLe (L₁ L₂ : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    IsAbsExtensor X L₁ → IsAbsExtensor X L₂

/-- Fedorchuk's dimension modulo an ANR-compactum `L`: `L-dim X ≤ n` iff `L^{*(n+1)} ∈ AE(X)`. -/
abbrev LDimLe (n : ℕ) (L : Type) [tL : TopologicalSpace L]
    (X : Type) [TopologicalSpace X] : Prop :=
  @IsAbsExtensor X _ (IteratedJoin n L) (iteratedJoinTop L tL n)

/-- Fedorchuk's dimension modulo a class `ℒ` of ANR-compacta: `ℒ-dim X ≤ n` iff every
`(n + 1)`-fold join of members of `ℒ` belongs to `AE(X)`. -/
abbrev ClassLDimLe (n : ℕ) {ι : Type} (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i))
    (X : Type) [TopologicalSpace X] : Prop :=
  ∀ f : Fin (n + 1) → ι,
    @IsAbsExtensor X _ (JoinTuple n (fun k => L (f k)))
      (joinTupleTop n (fun k => L (f k)) (fun k => tL (f k)))

/-- `L ∈ efd-C`: every compact metrizable space with `L-dim X < ∞` is finite-dimensional. -/
abbrev IsEfdC (L : Type) [TopologicalSpace L] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    (∃ m : ℕ, LDimLe m L X) → ∃ n : ℕ, CoveringDimLe n X

/-- `L ∈ efd^{(m,n)}-c`: every compact metrizable space with `L-dim X ≤ m` has `dim X ≤ n`. -/
abbrev IsEfdMN (m n : ℕ) (L : Type) [TopologicalSpace L] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → MetrizableSpace X →
    LDimLe m L X → CoveringDimLe n X

/-- Fedorchuk's finite inductive dimension `K-Ind X ≤ n` modulo a finite simplicial complex `K`. -/
abbrev KIndLe (n : ℕ) {m : ℕ} (K : Set (Finset (Fin m)))
    (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S →
      ∀ F : Fin m → Set X, (∀ i, IsClosed (F i)) →
        (∀ s : Finset (Fin m), s ∉ K → (⋂ i ∈ s, S ∩ F i) = ∅) →
        ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ S ∩ F i ⊆ U i) ∧
          (∀ s : Finset (Fin m), s ∉ K → (⋂ i ∈ s, S ∩ U i) = ∅) ∧
          R k (S \ ⋃ i, U i)

/-- Fedorchuk's transfinite inductive dimension `tr-K-Ind X ≤ α` modulo a simplicial complex `K`. -/
abbrev TrKIndLe (α : Ordinal.{0}) {m : ℕ} (K : Set (Finset (Fin m)))
    (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ F : Fin m → Set X, (∀ i, IsClosed (F i)) →
        (∀ s : Finset (Fin m), s ∉ K → (⋂ i ∈ s, S ∩ F i) = ∅) →
        ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ S ∩ F i ⊆ U i) ∧
          (∀ s : Finset (Fin m), s ∉ K → (⋂ i ∈ s, S ∩ U i) = ∅) ∧
          ∃ γ < β, R γ (S \ ⋃ i, U i)

/-- Fedorchuk's finite inductive dimension `L-Ind X ≤ n` modulo an ANR-compactum `L`. -/
abbrev LIndLe (n : ℕ) (L : Type) [TopologicalSpace L]
    (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S →
      ∀ (F : Set X), IsClosed F → ∀ f : ↥(S ∩ F) → L, Continuous f →
        ∃ U : Set X, IsOpen U ∧ S ∩ F ⊆ U ∧
          (∃ g : ↥(S ∩ U) → L, Continuous g ∧
            ∀ (x : X) (hx : x ∈ S ∩ F) (hu : x ∈ S ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧
          R k (S \ U)

/-- Fedorchuk's transfinite inductive dimension `tr-L-Ind X ≤ α` modulo an ANR-compactum `L`. -/
abbrev TrLIndLe (α : Ordinal.{0}) (L : Type) [TopologicalSpace L]
    (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ (F : Set X), IsClosed F → ∀ f : ↥(S ∩ F) → L, Continuous f →
        ∃ U : Set X, IsOpen U ∧ S ∩ F ⊆ U ∧
          (∃ g : ↥(S ∩ U) → L, Continuous g ∧
            ∀ (x : X) (hx : x ∈ S ∩ F) (hu : x ∈ S ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧
          ∃ γ < β, R γ (S \ U)

/-- Fedorchuk's finite inductive dimension `𝒦-Ind X ≤ n` modulo a class `𝒦` of complexes. -/
abbrev ClassKIndLe (n : ℕ) {ι : Type} (m : ι → ℕ) (K : ∀ i, Set (Finset (Fin (m i))))
    (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S →
      ∀ (i : ι) (F : Fin (m i) → Set X), (∀ j, IsClosed (F j)) →
        (∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, S ∩ F j) = ∅) →
        ∃ U : Fin (m i) → Set X, (∀ j, IsOpen (U j) ∧ S ∩ F j ⊆ U j) ∧
          (∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, S ∩ U j) = ∅) ∧
          R k (S \ ⋃ j, U j)

/-- Fedorchuk's transfinite inductive dimension `tr-𝒦-Ind X ≤ α` modulo a class `𝒦` of complexes. -/
abbrev ClassTrKIndLe (α : Ordinal.{0}) {ι : Type} (m : ι → ℕ)
    (K : ∀ i, Set (Finset (Fin (m i)))) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ (i : ι) (F : Fin (m i) → Set X), (∀ j, IsClosed (F j)) →
        (∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, S ∩ F j) = ∅) →
        ∃ U : Fin (m i) → Set X, (∀ j, IsOpen (U j) ∧ S ∩ F j ⊆ U j) ∧
          (∀ s : Finset (Fin (m i)), s ∉ K i → (⋂ j ∈ s, S ∩ U j) = ∅) ∧
          ∃ γ < β, R γ (S \ ⋃ j, U j)

/-- Fedorchuk's finite inductive dimension `ℒ-Ind X ≤ n` modulo a class `ℒ` of ANR-compacta. -/
abbrev ClassLIndLe (n : ℕ) {ι : Type} (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i))
    (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : ℕ → Set X → Prop, R (n + 1) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (k : ℕ) (S : Set X), R (k + 1) S →
      ∀ (i : ι) (F : Set X), IsClosed F →
        ∀ f : ↥(S ∩ F) → L i, @Continuous ↥(S ∩ F) (L i) inferInstance (tL i) f →
          ∃ U : Set X, IsOpen U ∧ S ∩ F ⊆ U ∧
            (∃ g : ↥(S ∩ U) → L i, @Continuous ↥(S ∩ U) (L i) inferInstance (tL i) g ∧
              ∀ (x : X) (hx : x ∈ S ∩ F) (hu : x ∈ S ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧
            R k (S \ U)

/-- Fedorchuk's transfinite inductive dimension `tr-ℒ-Ind X ≤ α` modulo a class `ℒ` of
ANR-compacta. -/
abbrev ClassTrLIndLe (α : Ordinal.{0}) {ι : Type} (L : ι → Type)
    (tL : ∀ i, TopologicalSpace (L i)) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ (i : ι) (F : Set X), IsClosed F →
        ∀ f : ↥(S ∩ F) → L i, @Continuous ↥(S ∩ F) (L i) inferInstance (tL i) f →
          ∃ U : Set X, IsOpen U ∧ S ∩ F ⊆ U ∧
            (∃ g : ↥(S ∩ U) → L i, @Continuous ↥(S ∩ U) (L i) inferInstance (tL i) g ∧
              ∀ (x : X) (hx : x ∈ S ∩ F) (hu : x ∈ S ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧
            ∃ γ < β, R γ (S \ U)

/-- Classical transfinite small inductive dimension `trind(X) ≤ α`. -/
abbrev TransfiniteSmallIndLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
          ∃ γ < β, R γ ((S ∩ closure (S ∩ V)) \ V)

/-- Classical transfinite large inductive dimension `trInd(X) ≤ α`. -/
abbrev TransfiniteLargeIndLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ F U : Set X, IsClosed F → IsOpen U → S ∩ F ⊆ U →
        ∃ V : Set X, IsOpen V ∧ S ∩ F ⊆ V ∧ V ⊆ U ∧
          ∃ γ < β, R γ ((S ∩ closure (S ∩ V)) \ V)

/-- Fedorchuk's large transfinite inductive dimension `tr-Ind_m(X) ≤ α` (`m ≥ 2`). -/
abbrev TransfiniteIndMLe (m : ℕ) (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ (U F : Fin m → Set X),
        (∀ i, IsOpen (U i) ∧ IsClosed (F i) ∧ S ∩ F i ⊆ U i) → (S ⊆ ⋃ i, U i) →
        Pairwise (fun i j => Disjoint (S ∩ F i) (S ∩ F j)) →
        ∃ O : Fin m → Set X,
          (∀ i, IsOpen (O i) ∧ S ∩ F i ⊆ O i ∧ O i ⊆ U i) ∧
          Pairwise (fun i j => Disjoint (S ∩ O i) (S ∩ O j)) ∧
          ∃ γ < β, R γ (S \ ⋃ i, O i)

/-- Fedorchuk's large transfinite inductive dimension `tr-Ind_∞(X) ≤ α`. -/
abbrev TransfiniteIndInftyLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ (k : ℕ) (U F : Fin k → Set X),
        (∀ i, IsOpen (U i) ∧ IsClosed (F i) ∧ S ∩ F i ⊆ U i) → (S ⊆ ⋃ i, U i) →
        Pairwise (fun i j => Disjoint (S ∩ F i) (S ∩ F j)) →
        ∃ O : Fin k → Set X,
          (∀ i, IsOpen (O i) ∧ S ∩ F i ⊆ O i ∧ O i ⊆ U i) ∧
          Pairwise (fun i j => Disjoint (S ∩ O i) (S ∩ O j)) ∧
          ∃ γ < β, R γ (S \ ⋃ i, O i)

/-- `K` is an *`I`-complex* (`K ∈ I-c`): `K-Ind X < ∞ → Ind X < ∞` for every normal `T₁` space. -/
abbrev IsIComplex {m : ℕ} (K : Set (Finset (Fin m))) : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∃ n : ℕ, KIndLe n K X) → ∃ d : ℕ, LargeInductiveDimLe d X

/-- `L` is an *`I`-polyhedron* (`L ∈ I-p`): `L-Ind X < ∞ → Ind X < ∞` for every normal `T₁`
space. -/
abbrev IsIPolyhedron (L : Type) [TopologicalSpace L] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∃ n : ℕ, LIndLe n L X) → ∃ d : ℕ, LargeInductiveDimLe d X

/-- `K` is an *`I^{(m,n)}`-complex*: `K-Ind X ≤ m → Ind X ≤ n` for every normal `T₁` space. -/
abbrev IsIMNComplex (p q : ℕ) {m : ℕ} (K : Set (Finset (Fin m))) : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    KIndLe p K X → LargeInductiveDimLe q X

/-- `L` is an *`I^{(m,n)}`-polyhedron*: `L-Ind X ≤ m → Ind X ≤ n` for every normal `T₁` space. -/
abbrev IsIMNPolyhedron (p q : ℕ) (L : Type) [TopologicalSpace L] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    LIndLe p L X → LargeInductiveDimLe q X

/-- `K` is a *`tr-I`-complex*: `tr-K-Ind X < ∞ → tr-Ind X < ∞` for every normal `T₁` space. -/
abbrev IsTrIComplex {m : ℕ} (K : Set (Finset (Fin m))) : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∃ α : Ordinal.{0}, TrKIndLe α K X) → ∃ β : Ordinal.{0}, TransfiniteLargeIndLe β X

/-- `L` is a *`tr-I`-polyhedron*: `tr-L-Ind X < ∞ → tr-Ind X < ∞` for every normal `T₁` space. -/
abbrev IsTrIPolyhedron (L : Type) [TopologicalSpace L] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    (∃ α : Ordinal.{0}, TrLIndLe α L X) → ∃ β : Ordinal.{0}, TransfiniteLargeIndLe β X

/-- A finite tuple of partial continuous maps `f_i : F_i → L_i` on closed subsets `F_i ⊆ X` is
*inessential* if each `f_i` extends continuously to an open `U_i ⊇ F_i` with `⋃ i, U i = univ`. -/
abbrev IsInessentialPCSeq {X : Type} [TopologicalSpace X] {k : ℕ}
    (L : Fin k → Type) (tL : ∀ i, TopologicalSpace (L i))
    (F : Fin k → Set X) (f : ∀ i, ↥(F i) → L i) : Prop :=
  ∃ U : Fin k → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧ (⋃ i, U i = univ) ∧
    ∀ i, ∃ g : ↥(U i) → L i, @Continuous ↥(U i) (L i) inferInstance (tL i) g ∧
      ∀ (x : X) (hx : x ∈ F i) (hu : x ∈ U i), g ⟨x, hu⟩ = f i ⟨x, hx⟩

/-- A normal `T₁` space `X` is *Smirnov weakly infinite-dimensional* (`S-wid`) if every sequence
of pairs of disjoint closed sets has a finite subsequence admitting partitions with empty
intersection. -/
abbrev IsSmirnovWid (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ A B : ℕ → Set X, (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
      ∃ (k : ℕ) (idx : Fin k → ℕ), Injective idx ∧
        ∃ U V : Fin k → Set X,
          (∀ j, IsOpen (U j) ∧ IsOpen (V j) ∧ Disjoint (U j) (V j) ∧
            A (idx j) ⊆ U j ∧ B (idx j) ⊆ V j) ∧
          (⋂ j, (U j ∪ V j)ᶜ) = ∅

/-- A normal `T₁` space `X` is *`L`-weakly infinite-dimensional* (`L-wid`) if every sequence of
partial continuous maps from closed subsets of `X` into `L` has a finite inessential
subsequence. -/
abbrev IsLWid (L : Type) [tL : TopologicalSpace L] (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ (F : ℕ → Set X) (f : ∀ n, ↥(F n) → L),
      (∀ n, IsClosed (F n) ∧ Continuous (f n)) →
      ∃ (k : ℕ) (idx : Fin k → ℕ), Injective idx ∧
        IsInessentialPCSeq (fun _ => L) (fun _ => tL) (fun j => F (idx j)) (fun j => f (idx j))

/-- A normal `T₁` space `X` belongs to `ℒ-wid` for a class `ℒ` of ANR-compacta if every sequence
of partial continuous maps into members of `ℒ` has a finite inessential subsequence. -/
abbrev IsClassLWid {ι : Type} (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i))
    (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ (c : ℕ → ι) (F : ℕ → Set X) (f : ∀ n, ↥(F n) → L (c n)),
      (∀ n, IsClosed (F n) ∧ @Continuous ↥(F n) (L (c n)) inferInstance (tL (c n)) (f n)) →
      ∃ (k : ℕ) (idx : Fin k → ℕ), Injective idx ∧
        IsInessentialPCSeq (fun j => L (c (idx j))) (fun j => tL (c (idx j)))
          (fun j => F (idx j)) (fun j => f (idx j))

/-- A normal `T₁` space `X` is *`K`-weakly infinite-dimensional* (`K-wid`, Alexandroff sense) if
every sequence of `K`-systems of closed sets admits `K`-neighborhoods covering `X`. -/
abbrev IsKWid {m : ℕ} (K : Set (Finset (Fin m))) (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ F : ℕ → Fin m → Set X,
      (∀ n, (∀ i, IsClosed (F n i)) ∧ ∀ s : Finset (Fin m), s ∉ K → (⋂ i ∈ s, F n i) = ∅) →
      ∃ U : ℕ → Fin m → Set X,
        (∀ n, (∀ i, IsOpen (U n i) ∧ F n i ⊆ U n i) ∧
          ∀ s : Finset (Fin m), s ∉ K → (⋂ i ∈ s, U n i) = ∅) ∧
        ⋃ n, ⋃ i, U n i = univ

/-- An ANR-compactum `L` is *ordinary* (Fedorchuk, Part II, Def. 3.1) if `L-wid = S-wid`. -/
abbrev IsOrdinaryANR (L : Type) [TopologicalSpace L] : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsLWid L X ↔ IsSmirnovWid X

/-- Borst's ordinal invariant `Ord M ≤ α` for a family `M` of nonempty finite subsets of `I`. -/
abbrev BorstOrdLe {I : Type} (M : Set (Set I)) (α : Ordinal.{0}) : Prop :=
  ∃ r : Set I → Ordinal.{0}, r ∅ ≤ α ∧
    (∀ σ : Set I, σ.Finite →
      (∃ τ : Set I, τ.Finite ∧ τ.Nonempty ∧ Disjoint σ τ ∧ σ ∪ τ ∈ M) → 0 < r σ) ∧
    ∀ (σ : Set I) (a : I), σ.Finite → a ∉ σ →
      (∃ τ : Set I, τ.Finite ∧ τ.Nonempty ∧ Disjoint (insert a σ) τ ∧ insert a σ ∪ τ ∈ M) →
      r (insert a σ) < r σ

/-- A partial continuous map from a closed subset of `X` into `L`. -/
abbrev PartialContMap (X L : Type) [TopologicalSpace X] [TopologicalSpace L] : Type :=
  {p : Σ F : Set X, ↥F → L // IsClosed p.fst ∧ Continuous p.snd}

/-- Fedorchuk's transfinite covering dimension `tr-L-dim X ≤ α` modulo an ANR-compactum `L`. -/
abbrev TrLDimLe (α : Ordinal.{0}) (L : Type) [tL : TopologicalSpace L]
    (X : Type) [TopologicalSpace X] : Prop :=
  BorstOrdLe
    {σ : Set (PartialContMap X L) | σ.Finite ∧ σ.Nonempty ∧
      ∀ (k : ℕ) (e : Fin k ≃ σ),
        ¬ IsInessentialPCSeq (fun _ => L) (fun _ => tL)
          (fun j => (e j).val.val.fst) (fun j => (e j).val.val.snd)} α

/-- Addis–Gresham *`C`-space*: every sequence of open covers admits pairwise disjoint open
refinements whose union covers `X`. -/
abbrev IsCSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ) →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰 n, V ⊆ U) ∧ (𝒱 n).PairwiseDisjoint id) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- Fedorchuk's `(m, n)-C`-space: normal `T₁` space in which every sequence of open covers of size
at most `m` admits open refinements of order at most `n` (each point lies in at most `n` of their
members) whose union covers `X`. -/
abbrev IsMNCSpace (m n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ 𝒰 : ℕ → Set (Set X),
      (∀ k, (∀ U ∈ 𝒰 k, IsOpen U) ∧ ⋃₀ 𝒰 k = univ ∧ (𝒰 k).Finite ∧ (𝒰 k).ncard ≤ m) →
      ∃ 𝒱 : ℕ → Set (Set X),
        (∀ k, (∀ V ∈ 𝒱 k, IsOpen V ∧ ∃ U ∈ 𝒰 k, V ⊆ U) ∧
          ∀ x : X, {V ∈ 𝒱 k | x ∈ V}.encard ≤ n) ∧
        ⋃ k, ⋃₀ 𝒱 k = univ

/-- Fedorchuk's `m-C`-space (`m ≥ 2`): `IsMNCSpace m 1 X`. -/
abbrev IsMCSpace (m : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  IsMNCSpace m 1 X

/-- Fedorchuk's `S-m-C`-space (Smirnov / finite-subsequence version of `m-C`). -/
abbrev IsSMCSpace (m : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ 𝒰 : ℕ → Set (Set X),
      (∀ k, (∀ U ∈ 𝒰 k, IsOpen U) ∧ ⋃₀ 𝒰 k = univ ∧ (𝒰 k).Finite ∧ (𝒰 k).ncard ≤ m) →
      ∃ (r : ℕ) (𝒱 : Fin r → Set (Set X)),
        (∀ j, (∀ V ∈ 𝒱 j, IsOpen V ∧ ∃ U ∈ 𝒰 j.val, V ⊆ U) ∧ (𝒱 j).PairwiseDisjoint id) ∧
        ⋃ j, ⋃₀ 𝒱 j = univ

/-- Fedorchuk's `sf-C`-space: normal `T₁` space in which every sequence of star-finite open covers
admits pairwise disjoint open refinements covering `X`. -/
abbrev IsSfCSpace (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ 𝒰 : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ ∧
        ∀ U ∈ 𝒰 n, {W ∈ 𝒰 n | (U ∩ W).Nonempty}.Finite) →
      ∃ 𝒱 : ℕ → Set (Set X),
        (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰 n, V ⊆ U) ∧ (𝒱 n).PairwiseDisjoint id) ∧
        ⋃ n, ⋃₀ 𝒱 n = univ

/-- Fedorchuk's `pf-C`-space: normal `T₁` space in which every sequence of point-finite open
covers admits pairwise disjoint open refinements covering `X`. -/
abbrev IsPfCSpace (X : Type) [TopologicalSpace X] : Prop :=
  NormalSpace X ∧ T1Space X ∧
    ∀ 𝒰 : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ ∧ ∀ x : X, {U ∈ 𝒰 n | x ∈ U}.Finite) →
      ∃ 𝒱 : ℕ → Set (Set X),
        (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰 n, V ⊆ U) ∧ (𝒱 n).PairwiseDisjoint id) ∧
        ⋃ n, ⋃₀ 𝒱 n = univ

/-- A space `X` is *completely paracompact* (Zarelua) if every open cover has an open refinement
contained in a countable union of star-finite open covers of `X`. -/
abbrev IsCompletelyParacompact (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒲 : ℕ → Set (Set X),
      (∀ n, (∀ W ∈ 𝒲 n, IsOpen W) ∧ ⋃₀ 𝒲 n = univ ∧
        ∀ W ∈ 𝒲 n, {V ∈ 𝒲 n | (W ∩ V).Nonempty}.Finite) ∧
      ∃ 𝒱 ⊆ ⋃ n, 𝒲 n, ⋃₀ 𝒱 = univ ∧ ∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U

/-- A space `X` is *countable-dimensional* in the covering-dimension sense if it is a countable
union of normal finite-dimensional subspaces. -/
abbrev IsCountableDimCovering (X : Type) [TopologicalSpace X] : Prop :=
  ∃ S : ℕ → Set X, (⋃ n, S n = univ) ∧
    ∀ n, NormalSpace ↥(S n) ∧ ∃ d : ℕ, CoveringDimLe d ↥(S n)

/-- Player TWO has a winning strategy in the transfinite selective-screenability game
`G_c^γ(𝒜, 𝒪)` of ordinal length `γ`. -/
abbrev TwoWinsSelectiveGame (γ : Ordinal.{0}) {X : Type} [TopologicalSpace X]
    (𝒜 : Set (Set (Set X))) : Prop :=
  ∃ s : (i : γ.ToType) → ({j : γ.ToType // j ≤ i} → Set (Set X)) → Set (Set X),
    ∀ A : γ.ToType → Set (Set X), (∀ i, A i ∈ 𝒜) →
      (∀ i : γ.ToType,
        (∀ D ∈ s i (fun j => A j.val), IsOpen D ∧ ∃ U ∈ A i, D ⊆ U) ∧
        (s i (fun j => A j.val)).PairwiseDisjoint id) ∧
      ⋃ i : γ.ToType, ⋃₀ s i (fun j => A j.val) = univ

/-- The family `𝒪_m` of all open covers of `X` of cardinality at most `m`. -/
abbrev openCoversSizeLe (m : ℕ) (X : Type) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 : Set (Set X) | (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧ 𝒰.Finite ∧ 𝒰.ncard ≤ m}

/-- A space `X` is *punctiform* if it contains no nondegenerate compact connected subset. -/
abbrev IsPunctiformSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ K : Set X, IsCompact K → IsConnected K → K.Subsingleton

/-- A compact metrizable space `X` is a *Pol's type space* if `X = X_0 ∪ ⋃_{i ≥ 1} X_i` where
`X_0` is punctiform and not countable-dimensional and `dim X_i ≤ 0` for all `i ≥ 1`. -/
abbrev IsPolTypeSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ S : ℕ → Set X, (⋃ n, S n = univ) ∧
    IsPunctiformSpace ↥(S 0) ∧ ¬ IsCountableDimCovering ↥(S 0) ∧
    ∀ n : ℕ, CoveringDimLe 0 ↥(S (n + 1))

/-- A subset `B ⊆ X` is *bounded in `X`* if every continuous real-valued function on `X` is
bounded on `B`. -/
abbrev IsBoundedSubset {X : Type} [TopologicalSpace X] (B : Set X) : Prop :=
  ∀ f : C(X, ℝ), ∃ M : ℝ, ∀ x ∈ B, |f x| ≤ M

/-- A Tychonoff space `X` is a *`b_r`-space* (Noble) if every real-valued function continuous on
every bounded subset is continuous on `X`. -/
abbrev IsBrSpace (X : Type) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∀ f : X → ℝ,
    (∀ B : Set X, IsBoundedSubset B → Continuous (fun x : ↥B => f x.val)) → Continuous f

/-- A Tychonoff space `X` is a *`b_f`-space* (Blanchard–Jourlin) if every real-valued function
whose restriction to each bounded subset extends continuously to `X` is continuous on `X`. -/
abbrev IsBfSpace (X : Type) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∀ f : X → ℝ,
    (∀ B : Set X, IsBoundedSubset B → ∃ g : C(X, ℝ), ∀ x ∈ B, g x = f x) → Continuous f

/-- A space `X` is *locally bounded* if every point has a bounded open neighborhood. -/
abbrev IsLocallyBoundedSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsBoundedSubset U

/-- A subset `B ⊆ X` is *`p`-bounded in `X`* (for `p ∈ ω*`) if every sequence of open subsets of
`X` meeting `B` has a `p`-limit in `X`. -/
abbrev IsPBoundedSubset {X : Type} [TopologicalSpace X] (p : Ultrafilter ℕ) (B : Set X) : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n ∩ B).Nonempty) →
    ∃ x : X, ∀ V : Set X, IsOpen V → x ∈ V → {n : ℕ | (V ∩ U n).Nonempty} ∈ p

/-- A subset `B ⊆ X` is *strongly bounded in `X`* if `B × A` is bounded in `X × Y` for every
Tychonoff space `Y` and every bounded subset `A ⊆ Y`. -/
abbrev IsStronglyBoundedSubset {X : Type} [TopologicalSpace X] (B : Set X) : Prop :=
  IsBoundedSubset B ∧ ∀ (Y : Type) [TopologicalSpace Y], T35Space Y →
    ∀ A : Set Y, IsBoundedSubset A → IsBoundedSubset (B ×ˢ A)

/-- A Tychonoff space `X` has *property `(b)`* if every bounded subset of `X` is strongly
bounded. -/
abbrev HasPropertyB (X : Type) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∀ B : Set X, IsBoundedSubset B → IsStronglyBoundedSubset B

/-- A subset `B ⊆ X` is *`C`-compact in `X`* if `f '' B` is compact for every continuous
`f : X → ℝ`. -/
abbrev IsCCompactSubset {X : Type} [TopologicalSpace X] (B : Set X) : Prop :=
  ∀ f : C(X, ℝ), IsCompact (f '' B)

/-- A subset `B ⊆ X` is *strongly `C`-compact in `X`* if `B × A` is `C`-compact in `X × Y` for
every Tychonoff space `Y` and every `C`-compact subset `A ⊆ Y`. -/
abbrev IsStronglyCCompactSubset {X : Type} [TopologicalSpace X] (B : Set X) : Prop :=
  IsCCompactSubset B ∧ ∀ (Y : Type) [TopologicalSpace Y], T35Space Y →
    ∀ A : Set Y, IsCCompactSubset A → IsCCompactSubset (B ×ˢ A)

/-- A Tychonoff space `X` has *property `(c)`* if every `C`-compact subset of `X` is strongly
`C`-compact. -/
abbrev HasPropertyC (X : Type) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∀ B : Set X, IsCCompactSubset B → IsStronglyCCompactSubset B

/-- Glicksberg closure equality `cl_{β(X × Y)}(A × B) = cl_{βX} A × cl_{βY} B` via the
equivalent continuous-extension characterization (Sanchis, Theorem 3.2(3)↔(4)). -/
abbrev SatisfiesGlicksbergProd {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (A : Set X) (B : Set Y) : Prop :=
  ∀ f : C(X × Y, ℝ),
    ∃ g : C(↥(closure (stoneCechUnit '' A)) × ↥(closure (stoneCechUnit '' B)), ℝ),
      ∀ (p : ↥(closure (stoneCechUnit '' A))) (q : ↥(closure (stoneCechUnit '' B)))
        (a : X) (b : Y), a ∈ A → b ∈ B →
        p.val = stoneCechUnit a → q.val = stoneCechUnit b → g (p, q) = f (a, b)

/-- Infinite-product Glicksberg closure equality
`cl_{β(∏ X_i)}(∏ A_i) = ∏ cl_{βX_i} A_i`. -/
abbrev SatisfiesGlicksbergPi {ι : Type} {X : ι → Type} [∀ i, TopologicalSpace (X i)]
    (A : ∀ i, Set (X i)) : Prop :=
  ∀ f : C((i : ι) → X i, ℝ),
    ∃ g : C((i : ι) → ↥(closure (stoneCechUnit '' A i)), ℝ),
      ∀ (p : (i : ι) → ↥(closure (stoneCechUnit '' A i))) (x : (i : ι) → X i),
        (∀ i, x i ∈ A i ∧ (p i).val = stoneCechUnit (x i)) → g p = f x

/-- A subset `A ⊆ X` is *`α`-open* if `A ⊆ int(cl(int(A)))`. -/
abbrev IsAlphaOpen {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  A ⊆ interior (closure (interior A))

/-- A subset `A ⊆ X` is *`α`-closed* if its complement is `α`-open. -/
abbrev IsAlphaClosed {X : Type} [TopologicalSpace X] (A : Set X) : Prop :=
  IsAlphaOpen Aᶜ

/-- A space `X` is *`αα`-paracompact* (Al-Zoubi) if every `α`-open cover admits an `α`-open
refinement that is locally finite in `X`. -/
abbrev IsAlphaAlphaParacompact (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsAlphaOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsAlphaOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
      ⋃₀ 𝒱 = univ ∧ LocallyFinite (fun V : 𝒱 => V.val)

/-- A space `X` is *`n`-open cleavable* over `Y` if every family of `n` open subsets of `X` is
simultaneously cleaved by a single continuous map `f : X → Y`. -/
abbrev IsNOpenCleavableOver (n : ℕ) (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ U : Fin n → Set X, (∀ i, IsOpen (U i)) →
    ∃ f : X → Y, Continuous f ∧ ∀ i, f ⁻¹' (f '' U i) = U i

/-- A space `X` is *`n`-point cleavable* over `Y` if for every `n`-tuple of points in `X` there is
a continuous map `f : X → Y` injective on those points (each fiber is a singleton). -/
abbrev IsNPointCleavableOver (n : ℕ) (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] :
    Prop :=
  ∀ x : Fin n → X, ∃ f : X → Y, Continuous f ∧ ∀ i, f ⁻¹' {f (x i)} = {x i}

/-- A space `X` contains a *pratriangle* (Arhangel'skii–Thompson) if there are three distinct
points `x₁, x₂, x₃` and three connected sets `X₁, X₂, X₃` with `x_i ∉ X_i` and `x_i ∈ X_j` for
`i ≠ j`. -/
abbrev ContainsPratriangle (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (x₁ x₂ x₃ : X) (X₁ X₂ X₃ : Set X),
    x₁ ≠ x₂ ∧ x₁ ≠ x₃ ∧ x₂ ≠ x₃ ∧
    IsConnected X₁ ∧ IsConnected X₂ ∧ IsConnected X₃ ∧
    x₁ ∉ X₁ ∧ x₂ ∈ X₁ ∧ x₃ ∈ X₁ ∧
    x₂ ∉ X₂ ∧ x₁ ∈ X₂ ∧ x₃ ∈ X₂ ∧
    x₃ ∉ X₃ ∧ x₁ ∈ X₃ ∧ x₂ ∈ X₃

/-- The simple triod (the letter "Y") embedded in `ℝ × ℝ`. -/
abbrev SimpleTriod : Set (ℝ × ℝ) :=
  {p : ℝ × ℝ | (0 ≤ p.1 ∧ p.1 ≤ 1 ∧ p.2 = 0) ∨
    (-1 ≤ p.1 ∧ p.1 ≤ 0 ∧ p.2 = 0) ∨
    (p.1 = 0 ∧ 0 ≤ p.2 ∧ p.2 ≤ 1)}

/-- A space `X` has a *uniform base at non-isolated points* (Lin–Lin) if it has a topological base
`B` such that for every non-isolated `x` and open `U ∋ x`, only finitely many `V ∈ B` contain `x`
without lying inside `U`. -/
abbrev HasUniformBaseAtNonIsolated (X : Type) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ x : X, ¬ IsOpen ({x} : Set X) →
      ∀ U : Set X, IsOpen U → x ∈ U → {V ∈ B | x ∈ V ∧ ¬ V ⊆ U}.Finite

/-- A Tychonoff space `X` is *projectively Rothberger* if every continuous image of `X` in a
separable metrizable space is Rothberger. -/
abbrev IsProjectivelyRothberger (X : Type) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∀ (Y : Type) [TopologicalSpace Y] (f : X → Y),
    SeparableSpace Y → MetrizableSpace Y → Continuous f → IsRothbergerSpace ↥(range f)

/-- The Borel `σ`-algebra on `X`: the smallest `σ`-algebra containing all closed subsets. -/
abbrev BorelSigmaAlgebra (X : Type) [TopologicalSpace X] : Set (Set X) :=
  {S : Set X | ∀ 𝒮 : Set (Set X),
    (∀ F, IsClosed F → F ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
    (∀ A : ℕ → Set X, (∀ n, A n ∈ 𝒮) → (⋃ n, A n) ∈ 𝒮) → S ∈ 𝒮}

/-- A finite countably additive nonnegative measure on a `σ`-algebra `𝒮`. -/
abbrev IsFiniteMeasureOn {X : Type} (𝒮 : Set (Set X)) (μ : Set X → ℝ) : Prop :=
  μ ∅ = 0 ∧ (∀ A ∈ 𝒮, 0 ≤ μ A) ∧
  (∀ A ∈ 𝒮, ∀ B ∈ 𝒮, Disjoint A B → μ (A ∪ B) = μ A + μ B) ∧
  ∀ A : ℕ → Set X, (∀ n, A n ∈ 𝒮) → Antitone A → (⋂ n, A n = ∅) →
    Tendsto (fun n => μ (A n)) atTop (𝓝 0)

/-- A finite regular Borel measure on `X` (approximable from inside by closed sets and from outside
by open sets). -/
abbrev IsRegularFiniteBorelMeasure {X : Type} [TopologicalSpace X] (μ : Set X → ℝ) : Prop :=
  IsFiniteMeasureOn (BorelSigmaAlgebra X) μ ∧
    ∀ A ∈ BorelSigmaAlgebra X, ∀ ε : ℝ, 0 < ε →
      ∃ F U : Set X, IsClosed F ∧ IsOpen U ∧ F ⊆ A ∧ A ⊆ U ∧ μ U - μ F < ε

/-- A finite Borel measure `μ` is *purely atomic* if every Borel set of positive measure contains
an atom. -/
abbrev IsPurelyAtomicBorelMeasure {X : Type} [TopologicalSpace X] (μ : Set X → ℝ) : Prop :=
  ∀ E ∈ BorelSigmaAlgebra X, 0 < μ E →
    ∃ A ∈ BorelSigmaAlgebra X, A ⊆ E ∧ 0 < μ A ∧
      ∀ B ∈ BorelSigmaAlgebra X, B ⊆ A → μ B = 0 ∨ μ B = μ A

/-- A space `X` is a *LOTS* if its topology is the order topology of a linear order. -/
abbrev IsLots (X : Type) [t : TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X, @OrderTopology X t o.toPreorder

/-- A space `X` is *monotonically dually countable* (Porter) if there is an order-reversing
operator sending each open neighborhood assignment `U` to a countable `s U` with
`⋃ x ∈ s U, U x = univ`. -/
abbrev IsMonotonicallyDuallyCountable (X : Type) [TopologicalSpace X] : Prop :=
  ∃ s : (X → Set X) → Set X,
    (∀ U : X → Set X, (∀ x, IsOpen (U x) ∧ x ∈ U x) →
      (s U).Countable ∧ ⋃ x ∈ s U, U x = univ) ∧
    ∀ U V : X → Set X, (∀ x, IsOpen (U x) ∧ x ∈ U x) → (∀ x, IsOpen (V x) ∧ x ∈ V x) →
      (∀ x, V x ⊆ U x) → s U ⊆ s V

/-- A space `X` is a *countably monotonically D-space* (Popvassilev–Porter) if each open
neighborhood assignment `U` is assigned a nonempty countable family `C U` of closed discrete
covering kernels that enlarges under refinement. -/
abbrev IsCountablyMonotonicallyDSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ C : (X → Set X) → Set (Set X),
    (∀ U : X → Set X, (∀ x, IsOpen (U x) ∧ x ∈ U x) →
      (C U).Countable ∧ (C U).Nonempty ∧
      ∀ D ∈ C U, IsClosed D ∧ IsDiscrete D ∧ ⋃ x ∈ D, U x = univ) ∧
    ∀ U V : X → Set X, (∀ x, IsOpen (U x) ∧ x ∈ U x) → (∀ x, IsOpen (V x) ∧ x ∈ V x) →
      (∀ x, V x ⊆ U x) → ∀ D ∈ C U, ∃ D' ∈ C V, D ⊆ D'

/-- Relative covering dimension `dim(Q, X) ≤ n` (Valuyeva; Georgiou–Megaritis, Def. 1.1). -/
abbrev RelDimLe (n : ℕ) {X : Type} [TopologicalSpace X] (Q : Set X) : Prop :=
  ∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
    ∃ (m : ℕ) (V : Fin m → Set ↥Q),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ Subtype.val ⁻¹' U i) ∧ (⋃ j, V j = univ) ∧
      ∀ q : ↥Q, {j : Fin m | q ∈ V j}.ncard ≤ n + 1

/-- Relative covering dimension `dim*(Q, X) ≤ n` (Valuyeva; Georgiou–Megaritis, Def. 1.2). -/
abbrev RelDimStarLe (n : ℕ) {X : Type} [TopologicalSpace X] (Q : Set X) : Prop :=
  ∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i = univ) →
    ∃ (m : ℕ) (V : Fin m → Set X),
      (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧ (Q ⊆ ⋃ j, V j) ∧
      ∀ x : X, {j : Fin m | x ∈ V j}.ncard ≤ n + 1

/-- A regular `T₁` space `X` is *productively Lindelöf* if `X × Y` is Lindelöf for every regular
`T₁` Lindelöf space `Y`. -/
abbrev IsProductivelyLindelof (X : Type) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧ ∀ (Y : Type) [TopologicalSpace Y],
    RegularSpace Y → T1Space Y → LindelofSpace Y → LindelofSpace (X × Y)

/-- A space `X` is *Alster* if every `G_δ`-cover of `X` finitely covering every compact subset has
a countable subcover. -/
abbrev IsAlsterSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒢 : Set (Set X), (∀ G ∈ 𝒢, IsGδ G) →
    (∀ K : Set X, IsCompact K → ∃ F : Finset (Set X), (∀ G ∈ F, G ∈ 𝒢) ∧ K ⊆ ⋃ G ∈ F, G) →
    ∃ ℋ ⊆ 𝒢, ℋ.Countable ∧ ⋃₀ ℋ = univ

/-- Existence of a *Michael space*: a regular `T₁` Lindelöf space whose product with the
irrationals `ℕ → ℕ` is not Lindelöf. -/
abbrev ExistsMichaelSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ LindelofSpace X ∧ ¬ LindelofSpace (X × (ℕ → ℕ))

/-- A space `X` is *co-analytic metrizable* if it is homeomorphic to the complement of a continuous
image of the Baire space `ℕ → ℕ` inside some Polish space. -/
abbrev IsCoAnalyticMetrizable (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (P : Type) (_ : TopologicalSpace P) (A : Set P) (f : (ℕ → ℕ) → P),
    PolishSpace P ∧ Continuous f ∧ range f = A ∧ Nonempty (X ≃ₜ ↥(Aᶜ))

/-- Scheepers's `ω₁`-length single-choice selection principle `S_1^{ω₁}(𝒪, 𝒪)`. -/
abbrev SatisfiesS1OmegaOne (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : OrdinalCombinatorics.OmegaOne → Set (Set X), (∀ α, 𝒰 α ∈ openCovers X) →
    ∃ U : OrdinalCombinatorics.OmegaOne → Set X, (∀ α, U α ∈ 𝒰 α) ∧ ⋃ α, U α = univ

/-- Scheepers's `ω₁`-length finite-choice selection principle `S_{fin}^{ω₁}(𝒪, 𝒪)`. -/
abbrev SatisfiesSfinOmegaOne (X : Type) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : OrdinalCombinatorics.OmegaOne → Set (Set X), (∀ α, 𝒰 α ∈ openCovers X) →
    ∃ F : OrdinalCombinatorics.OmegaOne → Finset (Set X),
      (∀ α, ∀ U ∈ F α, U ∈ 𝒰 α) ∧ ⋃ α, ⋃ U ∈ F α, U = univ

/-- Player ONE has a winning strategy in the `ω₁`-length Rothberger game `G_1^{ω₁}(𝒪, 𝒪)`. -/
abbrev OneWinsG1OmegaOne (X : Type) [TopologicalSpace X] : Prop :=
  ∃ σ : (α : OrdinalCombinatorics.OmegaOne) →
      ({β : OrdinalCombinatorics.OmegaOne // β < α} → Set X) → Set (Set X),
    (∀ α h, σ α h ∈ openCovers X) ∧
    ∀ U : OrdinalCombinatorics.OmegaOne → Set X,
      (∀ α, U α ∈ σ α (fun β => U β.val)) → ⋃ α, U α ≠ univ

/-- Player ONE has a winning strategy in the `ω₁`-length Menger game `G_{fin}^{ω₁}(𝒪, 𝒪)`. -/
abbrev OneWinsGfinOmegaOne (X : Type) [TopologicalSpace X] : Prop :=
  ∃ σ : (α : OrdinalCombinatorics.OmegaOne) →
      ({β : OrdinalCombinatorics.OmegaOne // β < α} → Finset (Set X)) → Set (Set X),
    (∀ α h, σ α h ∈ openCovers X) ∧
    ∀ F : OrdinalCombinatorics.OmegaOne → Finset (Set X),
      (∀ α, ∀ U ∈ F α, U ∈ σ α (fun β => F β.val)) →
      ⋃ α, ⋃ U ∈ F α, U ≠ univ

/-- The `G_δ`-modification topology on `X`, generated by all `G_δ` subsets of `X`. -/
abbrev gDeltaTopology (X : Type) [TopologicalSpace X] : TopologicalSpace X :=
  TopologicalSpace.generateFrom {G : Set X | IsGδ G}

/-- The `n`-fold hyperspace `C_n(X)` of nonempty closed subsets of `X` with at most `n` connected
components. -/
abbrev NFoldHyperspace (X : Type) [TopologicalSpace X] (n : ℕ) : Type :=
  {K : VietorisHyperspace X //
    ∃ (k : ℕ) (C : Fin k → Set X), k ≤ n ∧
      (∀ i, IsCompact (C i) ∧ IsConnected (C i)) ∧ K.val = ⋃ i, C i}

/-- A metric continuum `X` has *unique hyperspace `2^X`*. -/
abbrev HasUniqueVietoris (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsMetricContinuum Y →
    Nonempty (VietorisHyperspace X ≃ₜ VietorisHyperspace Y) → Nonempty (X ≃ₜ Y)

/-- A metric continuum `X` has *unique hyperspace `C_n(X)`*. -/
abbrev HasUniqueNFoldHyperspace (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsMetricContinuum Y →
    Nonempty (NFoldHyperspace X n ≃ₜ NFoldHyperspace Y n) → Nonempty (X ≃ₜ Y)

/-- A metric continuum `X` has *unique symmetric product `F_n(X)`*. -/
abbrev HasUniqueSymmetricProduct (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsMetricContinuum Y →
    Nonempty (SymmetricProductSpace X n ≃ₜ SymmetricProductSpace Y n) → Nonempty (X ≃ₜ Y)

/-- A point `v` is a *ramification point* of `X` if it is the unique common point of three
pairwise-meeting arcs in `X`. -/
abbrev IsRamificationPoint {X : Type} [TopologicalSpace X] (v : X) : Prop :=
  ∃ A₁ A₂ A₃ : Set X,
    Nonempty (↥A₁ ≃ₜ unitInterval) ∧ Nonempty (↥A₂ ≃ₜ unitInterval) ∧
    Nonempty (↥A₃ ≃ₜ unitInterval) ∧
    A₁ ∩ A₂ = {v} ∧ A₁ ∩ A₃ = {v} ∧ A₂ ∩ A₃ = {v}

/-- A point `e` is an *endpoint* of `X` if it is an endpoint of every arc in `X` containing it. -/
abbrev IsEndpoint {X : Type} [TopologicalSpace X] (e : X) : Prop :=
  ∀ f : unitInterval → X, IsEmbedding f → e ∈ range f → f 0 = e ∨ f 1 = e

/-- A *fan* is a dendroid with a unique ramification point. -/
abbrev IsFan (X : Type) [TopologicalSpace X] : Prop :=
  IsDendroid X ∧ ∃! v : X, IsRamificationPoint v

/-- A *smooth fan* is a fan embeddable into the cone over the Cantor set. -/
abbrev IsSmoothFan (X : Type) [TopologicalSpace X] : Prop :=
  IsFan X ∧ ∃ e : X → OnePoint ((ℕ → Bool) × ↥(Set.Ico (0 : ℝ) 1)), IsEmbedding e

/-- A *dendrite* is a locally connected metric continuum containing no simple closed curve. -/
abbrev IsDendrite (X : Type) [TopologicalSpace X] : Prop :=
  IsPeanoContinuum X ∧ ¬ ∃ e : Circle → X, IsEmbedding e

/-- A *compactification of the ray `[0, ∞)`* is a metric continuum containing a dense embedded
copy of `[0, ∞)`. -/
abbrev IsRayCompactification (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∃ e : ↥(Set.Ici (0 : ℝ)) → X, IsEmbedding e ∧ Dense (range e)

/-- A *compactification of the real line `ℝ`* is a metric continuum containing a dense embedded
copy of `ℝ`. -/
abbrev IsRealLineCompactification (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ ∃ e : ℝ → X, IsEmbedding e ∧ Dense (range e)

/-- An *indecomposable arc continuum* is an indecomposable metric continuum every proper
nondegenerate subcontinuum of which is an arc. -/
abbrev IsIndecomposableArcContinuum (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧ IsIndecomposableContinuum X ∧
    ∀ K : Set X, IsCompact K → IsConnected K → K.Nontrivial → K ≠ univ →
      Nonempty (↥K ≃ₜ unitInterval)

/-- A *circle-like continuum* is a metric continuum admitting arbitrarily fine continuous
surjections onto `S¹`. -/
abbrev IsCircleLikeContinuum (X : Type) [PseudoMetricSpace X] : Prop :=
  IsMetricContinuum X ∧ ∀ ε : ℝ, 0 < ε →
    ∃ f : X → Circle, Continuous f ∧ Surjective f ∧
      ∀ y : Circle, ∀ x₁ x₂ : X, f x₁ = y → f x₂ = y → dist x₁ x₂ < ε

/-- The *pseudo-arc*: a hereditarily indecomposable chainable metric continuum. -/
abbrev IsPseudoArc (X : Type) [PseudoMetricSpace X] : Prop :=
  IsChainableContinuum X ∧ IsHereditarilyIndecomposable X

/-- A free ultrafilter `U` on `X` is *connectedly generated* if it has a base of connected
subsets of `X`. -/
abbrev IsConnectedlyGeneratedFreeUltrafilter {X : Type} [TopologicalSpace X]
    (U : Ultrafilter X) : Prop :=
  (∀ x : X, U ≠ pure x) ∧ ∀ A ∈ U, ∃ C ∈ U, C ⊆ A ∧ IsConnected C

/-- A closed set `P` is a *partition* in `X` between disjoint closed sets `A` and `B`. -/
abbrev IsPartitionBetween {X : Type} [TopologicalSpace X] (A B P : Set X) : Prop :=
  IsClosed P ∧ Disjoint P (A ∪ B) ∧
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∪ V = Pᶜ

/-- A continuous surjection `g : P → Y` is an *`ω`-map* for an open cover `ω` of `X` if every
fiber lies inside a single member of `ω`. -/
abbrev IsOmegaMap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (ω : Set (Set X)) (P : Set X) (g : ↥P → Y) : Prop :=
  Continuous g ∧ Surjective g ∧ ∀ y : Y, ∃ U ∈ ω, Subtype.val '' (g ⁻¹' {y}) ⊆ U

/-- A compact Hausdorff space `X` is an *Alexandroff `𝒞`-manifold* (Todorov–Valov) if for any two
disjoint closed massive sets `A, B` there is an open cover `ω` such that no partition between `A`
and `B` admits an `ω`-map onto a compact Hausdorff space in `𝒞`. -/
abbrev IsAlexandroffManifoldFor (𝒞 : ∀ (Y : Type), TopologicalSpace Y → Prop)
    (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧
    ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      (interior A).Nonempty → (interior B).Nonempty →
      ∃ ω : Set (Set X), (∀ U ∈ ω, IsOpen U) ∧ ⋃₀ ω = univ ∧
        ∀ P : Set X, IsPartitionBetween A B P →
          ∀ (Y : Type) (tY : TopologicalSpace Y) (g : ↥P → Y),
            @CompactSpace Y tY → @T2Space Y tY → 𝒞 Y tY → ¬ @IsOmegaMap X Y _ tY ω P g

/-- A compact Hausdorff space `X` is a *Mazurkiewicz `𝒞`-manifold* if no countable union of proper
closed subsets in `𝒞` prevents joining any two disjoint massive closed sets by a continuum. -/
abbrev IsMazurkiewiczManifoldFor (𝒞 : ∀ (Y : Type), TopologicalSpace Y → Prop)
    (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧
    ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      (interior A).Nonempty → (interior B).Nonempty →
      ∀ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ F n ≠ univ ∧ 𝒞 ↥(F n) inferInstance) →
        ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ Disjoint K (⋃ n, F n) ∧
          (K ∩ A).Nonempty ∧ (K ∩ B).Nonempty

/-- A compact Hausdorff space `X` is a *strong Cantor `𝒞`-manifold* (Hadžiivanov) if it is not the
union of countably many proper closed sets `F i` such that the union of the intersections
`F i ∩ F j` with `i ≠ j` is in `𝒞`. -/
abbrev IsStrongCantorManifoldFor (𝒞 : ∀ (Y : Type), TopologicalSpace Y → Prop)
    (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧
    ¬ ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ F n ≠ univ) ∧ (⋃ n, F n) = univ ∧
      𝒞 ↥(⋃ i, ⋃ j, ⋃ (_ : i ≠ j), F i ∩ F j) inferInstance

/-- A space `X` has *at most countably many connected components* (`X ∈ 𝒦(ℵ₀)`). -/
abbrev HasAtMostCountablyManyComponents (X : Type) [TopologicalSpace X] : Prop :=
  ∃ C : Set (Set X), C.Countable ∧ (∀ K ∈ C, IsConnected K) ∧ ⋃₀ C = univ

/-- A compact metrizable space `X` is a *`V^n`-continuum* (Alexandroff) if it is an Alexandroff
manifold with respect to the class of spaces of covering dimension at most `n - 2`. For `n < 2`
this class consists of the empty spaces (dimension `-1`), so a `V^1`-continuum is a continuum. -/
abbrev IsVnContinuum (n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  IsAlexandroffManifoldFor (fun Y tY => (n < 2 → IsEmpty Y) ∧ (2 ≤ n → @CoveringDimLe (n - 2) Y tY))
    X

/-! ### Section 1: Fedorchuk, Dimensions Modulo Complexes I (`qagt-v28n1-p1-fedorchuk`) -/

/-- ZFC hereditarily normal compactum failing monotonicity of `dim`
[qagt-v28n1-p1-fedorchuk, Question 2.1, p. 6; Type A (ZFC)]. Does there exist in ZFC a
hereditarily normal compact Hausdorff space `X` containing a subspace `Y` with
`dim Y > dim X`? -/
def FedorchukHereditarilyNormalCompactDimSubspaceFailZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ) (Y : Set X),
    CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧
    CoveringDimLe n X ∧ ¬ CoveringDimLe n ↥Y

/-- Hurewicz-type dimension-lowering inequality for `L-dim` on compacta
[qagt-v28n1-p1-fedorchuk, Question 2.2, p. 7; Type A (ZFC)]. For every ANR-compactum `L` and
continuous map `f : X → Y` between compact Hausdorff spaces, does
`L-dim X ≤ L-dim Y + sup_y L-dim f⁻¹(y) + 1` hold? -/
def FedorchukLDimMapInequalityCompacta : Prop :=
  ∀ (L X Y : Type) [TopologicalSpace L] [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (m k : ℕ),
    IsANRCompact L → CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    Continuous f → LDimLe m L Y → (∀ y : Y, LDimLe k L ↥(f ⁻¹' {y})) →
    LDimLe (m + k + 1) L X

/-- Supremum formula for `ℒ-dim` over a class of ANR-compacta
[qagt-v28n1-p1-fedorchuk, Question 3.1, p. 9; Type A (ZFC)]. For every nonempty class `ℒ` of
ANR-compacta and normal `T₁` space `X`, does `sup {L-dim X : L ∈ ℒ} ≤ n` imply `ℒ-dim X ≤ n`? -/
def FedorchukClassLDimEqualsSupremum : Prop :=
  ∀ (ι : Type) (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i))
    (X : Type) [TopologicalSpace X] (n : ℕ),
    Nonempty ι → (∀ i, @IsANRCompact (L i) (tL i)) → NormalSpace X → T1Space X →
    (∀ i, @LDimLe n (L i) (tL i) X _) → ClassLDimLe n L tL X

/-- Join closure of the class `efd-C` of ANR-compacta
[qagt-v28n1-p1-fedorchuk, Question 3.2, p. 11; Type A (ZFC)]. If `L₁` and `L₂` are ANR-compacta
in `efd-C`, must their topological join `L₁ ∗ L₂` also belong to `efd-C`? -/
def FedorchukJoinPreservesEfdC : Prop :=
  ∀ (L₁ L₂ : Type) [t₁ : TopologicalSpace L₁] [t₂ : TopologicalSpace L₂],
    IsANRCompact L₁ → IsANRCompact L₂ → IsEfdC L₁ → IsEfdC L₂ →
    @IsEfdC (TopJoin L₁ L₂) (topJoinTop t₁ t₂)

/-- Suspension closure of the class `efd-C` of ANR-compacta
[qagt-v28n1-p1-fedorchuk, Question 3.3, p. 11; Type A (ZFC)]. If an ANR-compactum `L` belongs to
`efd-C`, must its suspension `Σ(L)` also belong to `efd-C`? -/
def FedorchukSuspensionPreservesEfdC : Prop :=
  ∀ (L : Type) [tL : TopologicalSpace L],
    IsANRCompact L → IsEfdC L → @IsEfdC (TopSuspension L) (topSuspensionTop tL)

/-- Multiplicativity of the minimal cube dimension `m(n, L)` for polyhedra
[qagt-v28n1-p1-fedorchuk, Question 4.1, p. 12; Type A (ZFC)]. For a compact polyhedron `L` with
non-contractible join `L ∗ L`, does the least `m` with `L-dim I^m = n` satisfy
`m(n, L) = n * m(1, L)` for every `n ≥ 1`? -/
def FedorchukMinimalCubeDimMultiplicative : Prop :=
  ∀ (L : Type) [tL : TopologicalSpace L],
    IsCompactPolyhedron L → ¬ @IsContractibleSpace (TopJoin L L) (topJoinTop tL tL) →
    ∀ (m₁ : ℕ),
      (LDimLe 1 L (Fin m₁ → unitInterval) ∧ ¬ LDimLe 0 L (Fin m₁ → unitInterval)) →
      (∀ k < m₁, LDimLe 0 L (Fin k → unitInterval)) →
      ∀ n : ℕ, 1 ≤ n →
        LDimLe n L (Fin (n * m₁) → unitInterval) ∧
        ¬ LDimLe (n - 1) L (Fin (n * m₁) → unitInterval) ∧
        ∀ k < n * m₁, LDimLe (n - 1) L (Fin k → unitInterval)

/-- Countable closed sum theorem for `K-Ind` in perfectly normal spaces
[qagt-v28n1-p1-fedorchuk, Question 7.1, p. 15; Type A (ZFC)]. If a perfectly normal `T₁` space `X`
is a countable union of closed subspaces `X_i` with `K-Ind X_i ≤ n`, must `K-Ind X ≤ n`? -/
def FedorchukCountableClosedSumKIndPerfectlyNormal : Prop :=
  ∀ (m n : ℕ) (K : Set (Finset (Fin m))) (X : Type) [TopologicalSpace X] (F : ℕ → Set X),
    IsSimplicialComplex m K → PerfectlyNormalSpace X → T1Space X →
    (∀ i, IsClosed (F i) ∧ KIndLe n K ↥(F i)) → (⋃ i, F i = univ) → KIndLe n K X

/-- Coincidence of `L_τ-Ind` and `L-Ind` on arbitrary normal spaces
[qagt-v28n1-p1-fedorchuk, Question 8.1, p. 15; Type A (ZFC)]. Does `K-Ind X = |K|-Ind X` hold for
every normal `T₁` space `X` and every finite simplicial complex `K`? -/
def FedorchukTriangulationIndEqualsPolyhedronInd : Prop :=
  ∀ (m n : ℕ) (K : Set (Finset (Fin m))) (X : Type) [TopologicalSpace X],
    IsSimplicialComplex m K → NormalSpace X → T1Space X →
    (KIndLe n K X ↔ LIndLe n ↥(GeomRealization K) X)

/-- Supremum formula for `𝒦-Ind` over a class of simplicial complexes
[qagt-v28n1-p1-fedorchuk, Question 8.2 (complexes), p. 16; Type A (ZFC)]. For every nonempty class
`𝒦` of finite simplicial complexes and normal `T₁` space `X`, does `sup {K-Ind X : K ∈ 𝒦} ≤ n`
imply `𝒦-Ind X ≤ n`? -/
def FedorchukClassKIndEqualsSupremum : Prop :=
  ∀ (ι : Type) (m : ι → ℕ) (K : ∀ i, Set (Finset (Fin (m i))))
    (X : Type) [TopologicalSpace X] (n : ℕ),
    Nonempty ι → (∀ i, IsSimplicialComplex (m i) (K i)) → NormalSpace X → T1Space X →
    (∀ i, KIndLe n (K i) X) → ClassKIndLe n m K X

/-- Supremum formula for `ℒ-Ind` over a class of ANR-compacta
[qagt-v28n1-p1-fedorchuk, Question 8.2 (ANR-compacta), p. 16; Type A (ZFC)]. For every nonempty
class `ℒ` of ANR-compacta and normal `T₁` space `X`, does `sup {L-Ind X : L ∈ ℒ} ≤ n` imply
`ℒ-Ind X ≤ n`? -/
def FedorchukClassLIndEqualsSupremum : Prop :=
  ∀ (ι : Type) (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i))
    (X : Type) [TopologicalSpace X] (n : ℕ),
    Nonempty ι → (∀ i, @IsANRCompact (L i) (tL i)) → NormalSpace X → T1Space X →
    (∀ i, @LIndLe n (L i) (tL i) X _) → ClassLIndLe n L tL X

/-- Homotopy invariance of `L-Ind` on arbitrary normal spaces
[qagt-v28n1-p1-fedorchuk, Question 8.3, p. 16; Type A (ZFC)]. If two ANR-compacta satisfy
`L₁ ≅ L₂`, does `L₁-Ind X = L₂-Ind X` hold for every normal `T₁` space `X`? -/
def FedorchukHomotopyEquivPreservesLInd : Prop :=
  ∀ (L₁ L₂ X : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] [TopologicalSpace X] (n : ℕ),
    IsANRCompact L₁ → IsANRCompact L₂ → IsHomotopyEquivDom L₁ L₂ →
    NormalSpace X → T1Space X → (LIndLe n L₁ X ↔ LIndLe n L₂ X)

/-- Coincidence of `L-Ind` with `Ind` for disconnected ANR-compacta on all normal spaces
[qagt-v28n1-p1-fedorchuk, Question 8.4, p. 17; Type A (ZFC)]. Does `L-Ind X = Ind X` hold for
every normal `T₁` space `X` whenever `L` is a disconnected ANR-compactum? -/
def FedorchukDisconnectedLIndEqualsLargeInd : Prop :=
  ∀ (L X : Type) [TopologicalSpace L] [TopologicalSpace X] (n : ℕ),
    IsANRCompact L → ¬ ConnectedSpace L → NormalSpace X → T1Space X →
    (LIndLe n L X ↔ LargeInductiveDimLe n X)

/-- Monotonicity of `L-Ind` under homotopy domination on arbitrary normal spaces
[qagt-v28n1-p1-fedorchuk, Question 8.5, p. 17; Type A (ZFC)]. If `L₁ ≤_h L₂` for ANR-compacta,
does `L₁-Ind X ≤ L₂-Ind X` hold for every normal `T₁` space `X`? -/
def FedorchukHomotopyDominatedMonotoneLInd : Prop :=
  ∀ (L₁ L₂ X : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] [TopologicalSpace X] (n : ℕ),
    IsANRCompact L₁ → IsANRCompact L₂ → IsHomotopyDominated L₁ L₂ →
    NormalSpace X → T1Space X → LIndLe n L₂ X → LIndLe n L₁ X

/-- Contravariance of `L-Ind` under the extension preorder on normal spaces
[qagt-v28n1-p1-fedorchuk, Question 8.6, p. 17; Type A (ZFC)]. If `ext(L₁) ≤ ext(L₂)` for
ANR-compacta, does `L₂-Ind X ≤ L₁-Ind X` hold for every compact Hausdorff space `X`? -/
def FedorchukExtPreorderReversesLInd : Prop :=
  ∀ (L₁ L₂ X : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] [TopologicalSpace X] (n : ℕ),
    IsANRCompact L₁ → IsANRCompact L₂ → ExtLe L₁ L₂ →
    CompactSpace X → T2Space X → LIndLe n L₁ X → LIndLe n L₂ X

/-- Compact Hausdorff space separating `K-dim = 2` from `K-Ind = n ≥ 3`
[qagt-v28n1-p1-fedorchuk, Question 8.7, p. 18; Type A (ZFC)]. For every finite simplicial complex
`K` with non-contractible join `|K| ∗ |K|` and every `n ≥ 3`, does there exist a compact
Hausdorff space `X` with `K-dim X = 2` and `K-Ind X = n`? -/
def FedorchukCompactSeparatingKDimTwoFromKIndN : Prop :=
  ∀ (m n : ℕ) (K : Set (Finset (Fin m))),
    IsSimplicialComplex m K → 3 ≤ n →
    ¬ @IsContractibleSpace (TopJoin ↥(GeomRealization K) ↥(GeomRealization K))
      (topJoinTop inferInstance inferInstance) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧
      LDimLe 2 ↥(GeomRealization K) X ∧ ¬ LDimLe 1 ↥(GeomRealization K) X ∧
      KIndLe n K X ∧ ¬ KIndLe (n - 1) K X

/-- Equality of `I`-complexes and `I`-polyhedra
[qagt-v28n1-p1-fedorchuk, Question 9.1, p. 18; Type A (ZFC)]. Is every finite simplicial complex
`K` whose geometric realization `|K|` is an `I`-polyhedron also an `I`-complex? -/
def FedorchukIComplexEqualsIPolyhedron : Prop :=
  ∀ (m : ℕ) (K : Set (Finset (Fin m))),
    IsSimplicialComplex m K → IsIPolyhedron ↥(GeomRealization K) → IsIComplex K

/-- Equality of `I`-polyhedra and the class `efd-C`
[qagt-v28n1-p1-fedorchuk, Question 9.2, p. 18; Type A (ZFC)]. Is every compact polyhedron
belonging to `efd-C` an `I`-polyhedron? -/
def FedorchukIPolyhedronEqualsEfdC : Prop :=
  ∀ (L : Type) [TopologicalSpace L],
    IsCompactPolyhedron L → IsEfdC L → IsIPolyhedron L

/-- Equality of `I^{(m,n)}`-complexes and `I^{(m,n)}`-polyhedra
[qagt-v28n1-p1-fedorchuk, Question 9.4, p. 20; Type A (ZFC)]. For `0 ≤ p ≤ q`, is every finite
simplicial complex `K` whose realization is an `I^{(p,q)}`-polyhedron an `I^{(p,q)}`-complex? -/
def FedorchukIMNComplexEqualsIMNPolyhedron : Prop :=
  ∀ (p q m : ℕ) (K : Set (Finset (Fin m))),
    p ≤ q → IsSimplicialComplex m K →
    IsIMNPolyhedron p q ↥(GeomRealization K) → IsIMNComplex p q K

/-- Equality of `I^{(m,n)}`-polyhedra and `efd^{(m,n)}-c`
[qagt-v28n1-p1-fedorchuk, Question 9.5, p. 20; Type A (ZFC)]. For `0 ≤ p ≤ q`, is every compact
polyhedron in `efd^{(p,q)}-c` an `I^{(p,q)}`-polyhedron? -/
def FedorchukIMNPolyhedronEqualsEfdMN : Prop :=
  ∀ (p q : ℕ) (L : Type) [TopologicalSpace L],
    p ≤ q → IsCompactPolyhedron L → IsEfdMN p q L → IsIMNPolyhedron p q L

/-- Exhaustion of `I`-polyhedra by `⋃_n I^{(0,n)}-p`
[qagt-v28n1-p1-fedorchuk, Question 9.6, p. 20; Type A (ZFC)]. Is the class `I-p` equal to
`⋃_n I^{(0,n)}-p`, that is, is a compact polyhedron `L` an `I`-polyhedron exactly when it belongs
to `I^{(0,n)}-p` for some `n : ℕ`? -/
def FedorchukIPolyhedronUnionOfI0N : Prop :=
  ∀ (L : Type) [TopologicalSpace L],
    IsCompactPolyhedron L → (IsIPolyhedron L ↔ ∃ n : ℕ, IsIMNPolyhedron 0 n L)

/-- Exhaustion of `I`-complexes by `⋃_n I^{(0,n)}-c`
[qagt-v28n1-p1-fedorchuk, Question 9.7, p. 21; Type A (ZFC)]. Is the class `I-c` equal to
`⋃_n I^{(0,n)}-c`, that is, is a simplicial complex `K` an `I`-complex exactly when it belongs to
`I^{(0,n)}-c` for some `n : ℕ`? -/
def FedorchukIComplexUnionOfI0N : Prop :=
  ∀ (m : ℕ) (K : Set (Finset (Fin m))),
    IsSimplicialComplex m K → (IsIComplex K ↔ ∃ n : ℕ, IsIMNComplex 0 n K)

/-- Elementarity of the dimension scale of every `C`-compactum
[qagt-v28n1-p1-fedorchuk, Question 10.1, p. 21; Type A (ZFC)]. Does every infinite-dimensional
compact metrizable `C`-space contain closed subsets of every finite covering dimension `n`? -/
def FedorchukCCompactumElementaryDimScale : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsCSpace X →
    (∀ d : ℕ, ¬ CoveringDimLe d X) →
    ∀ n : ℕ, ∃ F : Set X, IsClosed F ∧ F.Nonempty ∧
      CoveringDimLe n ↥F ∧ (1 ≤ n → ¬ CoveringDimLe (n - 1) ↥F)

/-- Metrizable compactum with non-elementary stable dimension scale containing 1
[qagt-v28n1-p1-fedorchuk, Question 10.2, p. 22; Type A (ZFC)]. Does there exist an
infinite-dimensional compact metrizable space `X` whose dimension scale contains `1`, omits some
finite dimension `k ≥ 2`, and is stable (`sc(F) = [0, dim F] ∩ sc(X)` for all closed `F`)? -/
def FedorchukMetricCompactumNonElementaryStableScaleOne : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (k : ℕ),
    CompactSpace X ∧ MetrizableSpace X ∧ 2 ≤ k ∧
    (∀ d : ℕ, ¬ CoveringDimLe d X) ∧
    (∃ F₁ : Set X, IsClosed F₁ ∧ F₁.Nonempty ∧ CoveringDimLe 1 ↥F₁ ∧ ¬ CoveringDimLe 0 ↥F₁) ∧
    (∀ F : Set X, IsClosed F → F.Nonempty → ¬ (CoveringDimLe k ↥F ∧ ¬ CoveringDimLe (k - 1) ↥F)) ∧
    ∀ (F : Set X) (m : ℕ), IsClosed F → F.Nonempty → 1 ≤ m →
      (∃ H : Set X, IsClosed H ∧ H.Nonempty ∧ CoveringDimLe m ↥H ∧ ¬ CoveringDimLe (m - 1) ↥H) →
      ¬ CoveringDimLe (m - 1) ↥F →
      ∃ G : Set X, IsClosed G ∧ G ⊆ F ∧ G.Nonempty ∧
        CoveringDimLe m ↥G ∧ ¬ CoveringDimLe (m - 1) ↥G

/-- Countable-dimensionality of compacta mapping onto zero-dimensional compacta with
finite-dimensional fibers [qagt-v28n1-p1-fedorchuk, Question 10.7, p. 23; Type A (ZFC)]. If
`f : X → Y` is a continuous map between compact Hausdorff spaces with `dim Y = 0` and
`dim f⁻¹(y) < ∞` for all `y ∈ Y`, must `X` be countable-dimensional? -/
def FedorchukZeroDimTargetFiniteDimFibersCountableDim : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
    Continuous f → CoveringDimLe 0 Y →
    (∀ y : Y, ∃ n : ℕ, CoveringDimLe n ↥(f ⁻¹' {y})) →
    IsCountableDimCovering X

/-- Finite-dimensional compactum without intermediate dimensions on normal subspaces
[qagt-v28n1-p1-fedorchuk, Question 10.8, p. 24; Type A (ZFC)]. Does there exist a compact
Hausdorff space `X` of covering dimension `n ≥ 2` such that every normal subspace `Y ⊆ X` has
either `dim Y ≤ 0` or `dim Y = n`? -/
def FedorchukFiniteDimCompactNoIntermediateNormalSubspaces : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    CompactSpace X ∧ T2Space X ∧ 2 ≤ n ∧
    CoveringDimLe n X ∧ ¬ CoveringDimLe (n - 1) X ∧
    ∀ Y : Set X, NormalSpace ↥Y →
      CoveringDimLe 0 ↥Y ∨ (CoveringDimLe n ↥Y ∧ ¬ CoveringDimLe (n - 1) ↥Y)

/-! ### Section 2: Fedorchuk, Dimensions Modulo Complexes II (`qagt-v28n1-p27-fedorchuk`) -/

/-- Inclusion `wid ⊆ K-wid` for every finite simplicial complex `K`
[qagt-v28n1-p27-fedorchuk, Question 2.1, p. 6; Type A (ZFC)]. Is every weakly
infinite-dimensional normal `T₁` space also `K`-weakly infinite-dimensional for every finite
simplicial complex `K`? -/
def FedorchukWidSubsetKWid : Prop :=
  ∀ (m : ℕ) (K : Set (Finset (Fin m))) (X : Type) [TopologicalSpace X],
    IsSimplicialComplex m K → NormalSpace X → T1Space X →
    IsWeaklyInfiniteDimensional X → IsKWid K X

/-- Equality `(L₁ × L₂)-wid = (L₁ ∨ L₂)-wid` for ANR-compacta
[qagt-v28n1-p27-fedorchuk, Question 2.2, p. 8; Type A (ZFC)]. For pointed ANR-compacta
`(L₁, x₁)` and `(L₂, x₂)`, does the class `(L₁ × L₂)-wid` coincide with `(L₁ ∨ L₂)-wid`? -/
def FedorchukProductWidEqualsWedgeWid : Prop :=
  ∀ (L₁ L₂ X : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] [TopologicalSpace X]
    (x₁ : L₁) (x₂ : L₂),
    IsANRCompact L₁ → IsANRCompact L₂ →
    (IsLWid (L₁ × L₂) X ↔ IsLWid (WedgeAt L₁ L₂ x₁ x₂) X)

/-- Weak infinite-dimensionality of completely paracompact spaces with defined `trind`
[qagt-v28n1-p27-fedorchuk, Question 2.5, p. 11; Type A (ZFC)]. Is every completely paracompact
regular Hausdorff space with defined transfinite small inductive dimension `trind(X)` weakly
infinite-dimensional? Regularity is part of the usual setting of complete paracompactness (a
regular completely paracompact space is paracompact, hence normal); without it a countable
non-regular Hausdorff space with `ind ≤ 1` is completely paracompact but not normal, so not weakly
infinite-dimensional. -/
def FedorchukCompletelyParacompactTransfiniteIndIsWid : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → RegularSpace X → IsCompletelyParacompact X →
    (∃ α : Ordinal.{0}, TransfiniteSmallIndLe α X) → IsWeaklyInfiniteDimensional X

/-- Join of two ordinary compact polyhedra is ordinary
[qagt-v28n1-p27-fedorchuk, Question 3.1, p. 12; Type A (ZFC)]. If `K` and `L` are ordinary
compact polyhedra, must their join `K ∗ L` be ordinary? -/
def FedorchukJoinOfOrdinaryPolyhedraIsOrdinary : Prop :=
  ∀ (K L : Type) [tK : TopologicalSpace K] [tL : TopologicalSpace L],
    IsCompactPolyhedron K → IsCompactPolyhedron L →
    IsOrdinaryANR K → IsOrdinaryANR L →
    @IsOrdinaryANR (TopJoin K L) (topJoinTop tK tL)

/-- Suspension of an ordinary compact polyhedron is ordinary
[qagt-v28n1-p27-fedorchuk, Question 3.2, p. 12; Type A (ZFC)]. If `L` is an ordinary compact
polyhedron, must its suspension `Σ(L)` be ordinary? -/
def FedorchukSuspensionOfOrdinaryPolyhedronIsOrdinary : Prop :=
  ∀ (L : Type) [tL : TopologicalSpace L],
    IsCompactPolyhedron L → IsOrdinaryANR L →
    @IsOrdinaryANR (TopSuspension L) (topSuspensionTop tL)

/-- Desuspension of ordinariness for compact polyhedra
[qagt-v28n1-p27-fedorchuk, Question 3.3, p. 12; Type A (ZFC)]. If the suspension `Σ(L)` of a
compact polyhedron `L` is ordinary, must `L` itself be ordinary? -/
def FedorchukOrdinarySuspensionImpliesOrdinary : Prop :=
  ∀ (L : Type) [tL : TopologicalSpace L],
    IsCompactPolyhedron L → @IsOrdinaryANR (TopSuspension L) (topSuspensionTop tL) →
    IsOrdinaryANR L

/-- Class `ℒ-wid = S-wid` for classes of ordinary ANR-compacta
[qagt-v28n1-p27-fedorchuk, Question 3.4, p. 12; Type A (ZFC)]. If every member of a nonempty
class `ℒ` of ANR-compacta is ordinary, must `ℒ-wid = S-wid` hold? -/
def FedorchukClassOfOrdinaryANRsHasSWid : Prop :=
  ∀ (ι : Type) (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i))
    (X : Type) [TopologicalSpace X],
    Nonempty ι → (∀ i, @IsANRCompact (L i) (tL i) ∧ @IsOrdinaryANR (L i) (tL i)) →
    (IsClassLWid L tL X ↔ IsSmirnovWid X)

/-- Pair `{L₁, L₂}-wid = S-wid` for two ordinary ANR-compacta
[qagt-v28n1-p27-fedorchuk, Question 3.5, p. 12; Type A (ZFC)]. If `L₁` and `L₂` are ordinary
ANR-compacta, must `{L₁, L₂}-wid = S-wid` hold? -/
def FedorchukPairOfOrdinaryANRsHasSWid : Prop :=
  ∀ (L₁ L₂ X : Type) [t₁ : TopologicalSpace L₁] [t₂ : TopologicalSpace L₂] [TopologicalSpace X],
    IsANRCompact L₁ → IsANRCompact L₂ → IsOrdinaryANR L₁ → IsOrdinaryANR L₂ →
    (IsClassLWid (fun b : Bool => match b with | true => L₁ | false => L₂)
      (fun b : Bool => match b with | true => t₁ | false => t₂) X ↔ IsSmirnovWid X)

/-- Union of two ordinary subpolyhedra over an ordinary intersection
[qagt-v28n1-p27-fedorchuk, Question 3.10, p. 15; Type A (ZFC)]. If a compact polyhedron
`L = L₁ ∪ L₂` is the union of two closed subpolyhedra such that `L₁`, `L₂`, and `L₁ ∩ L₂` are
ordinary, must `L` be ordinary? -/
def FedorchukUnionOrdinarySubpolyhedraIsOrdinary : Prop :=
  ∀ (L : Type) [TopologicalSpace L] (L₁ L₂ : Set L),
    IsCompactPolyhedron L → IsClosed L₁ → IsClosed L₂ → L₁ ∪ L₂ = univ →
    IsCompactPolyhedron ↥L₁ → IsCompactPolyhedron ↥L₂ →
    IsCompactPolyhedron ↥(L₁ ∩ L₂) →
    IsOrdinaryANR ↥L₁ → IsOrdinaryANR ↥L₂ → IsOrdinaryANR ↥(L₁ ∩ L₂) →
    IsOrdinaryANR L

/-- Excision of an ordinary subpolyhedron from an ordinary polyhedron
[qagt-v28n1-p27-fedorchuk, Question 3.11, p. 15; Type A (ZFC)]. If an ordinary compact polyhedron
`L = L₁ ∪ L₂` is the union of two closed subpolyhedra with `L₁` and `L₁ ∩ L₂` ordinary, must
`L₂` be ordinary? -/
def FedorchukComplementSubpolyhedronIsOrdinary : Prop :=
  ∀ (L : Type) [TopologicalSpace L] (L₁ L₂ : Set L),
    IsCompactPolyhedron L → IsOrdinaryANR L → IsClosed L₁ → IsClosed L₂ → L₁ ∪ L₂ = univ →
    IsCompactPolyhedron ↥L₁ → IsCompactPolyhedron ↥L₂ →
    IsCompactPolyhedron ↥(L₁ ∩ L₂) →
    IsOrdinaryANR ↥L₁ → IsOrdinaryANR ↥(L₁ ∩ L₂) → IsOrdinaryANR ↥L₂

/-- Monotonicity of `L-wid` with respect to the extension preorder
[qagt-v28n1-p27-fedorchuk, Question 3.12, p. 15; Type A (ZFC)]. If `ext(L₁) ≤ ext(L₂)` for
ANR-compacta, does `L₁-wid ⊆ L₂-wid` hold? -/
def FedorchukExtPreorderImpliesWidInclusion : Prop :=
  ∀ (L₁ L₂ X : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] [TopologicalSpace X],
    IsANRCompact L₁ → IsANRCompact L₂ → ExtLe L₁ L₂ → IsLWid L₁ X → IsLWid L₂ X

/-- Downward closure of ordinary ANR-compacta under the extension preorder
[qagt-v28n1-p27-fedorchuk, Question 3.13, p. 15; Type A (ZFC)]. If `ext(L₁) ≤ ext(L₂)` for
ANR-compacta and `L₂` is ordinary, must `L₁` be ordinary? -/
def FedorchukExtPreorderPreservesOrdinaryDownward : Prop :=
  ∀ (L₁ L₂ : Type) [TopologicalSpace L₁] [TopologicalSpace L₂],
    IsANRCompact L₁ → IsANRCompact L₂ → ExtLe L₁ L₂ → IsOrdinaryANR L₂ → IsOrdinaryANR L₁

/-- Inclusion `𝒪 ⊆ efd-C` for ordinary ANR-compacta
[qagt-v28n1-p27-fedorchuk, Question 3.14, p. 15; Type A (ZFC)]. Does every ordinary ANR-compactum
belong to `efd-C`? -/
def FedorchukOrdinaryANRSubsetEfdC : Prop :=
  ∀ (L : Type) [TopologicalSpace L], IsANRCompact L → IsOrdinaryANR L → IsEfdC L

/-- Coincidence of `(m, n)-C` with `S-wid` for `m > 2n`
[qagt-v28n1-p27-fedorchuk, Question 4.1, p. 19; Type A (ZFC)]. For all positive integers `m, n`
with `m > 2n`, does the class of `(m, n)-C`-spaces coincide with `S-wid` on compact metrizable
spaces? -/
def FedorchukMNCClassEqualsSWid : Prop :=
  ∀ (m n : ℕ) (X : Type) [TopologicalSpace X],
    1 ≤ n → 2 * n < m → CompactSpace X → MetrizableSpace X →
    (IsMNCSpace m n X ↔ IsSmirnovWid X)

/-- Every paracompact countable-dimensional space is a `C`-space
[qagt-v28n1-p27-fedorchuk, Question 4.3, p. 20; Type A (ZFC)]. Is every paracompact Hausdorff
countable-dimensional space a `C`-space? -/
def FedorchukParacompactCountableDimIsCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → T2Space X → IsCountableDimCovering X → IsCSpace X

/-- Closed subspaces of `sf-C`-spaces
[qagt-v28n1-p27-fedorchuk, Question 4.4 (`sf-C`), p. 20; Type A (ZFC)]. Is every closed subspace
of an `sf-C`-space an `sf-C`-space? -/
def FedorchukClosedSubspaceOfSfCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (F : Set X),
    IsSfCSpace X → IsClosed F → IsSfCSpace ↥F

/-- Closed subspaces of `pf-C`-spaces
[qagt-v28n1-p27-fedorchuk, Question 4.4 (`pf-C`), p. 20; Type A (ZFC)]. Is every closed subspace
of a `pf-C`-space a `pf-C`-space? -/
def FedorchukClosedSubspaceOfPfCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (F : Set X),
    IsPfCSpace X → IsClosed F → IsPfCSpace ↥F

/-- Every metacompact countable-dimensional space is a `C`-space
[qagt-v28n1-p27-fedorchuk, Question 4.6, p. 21; Type A (ZFC)]. Is every metacompact Hausdorff
countable-dimensional space a `C`-space? -/
def FedorchukMetacompactCountableDimIsCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    MetacompactSpace X → T2Space X → IsCountableDimCovering X → IsCSpace X

/-- Every hereditarily metacompact countable-dimensional space is a `C`-space
[qagt-v28n1-p27-fedorchuk, Question 4.7, p. 21; Type A (ZFC)]. Is every hereditarily metacompact
Hausdorff countable-dimensional space a `C`-space? -/
def FedorchukHereditarilyMetacompactCountableDimIsCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → (∀ S : Set X, MetacompactSpace ↥S) → IsCountableDimCovering X → IsCSpace X

/-- Upper bound `tp_{(𝒜, 𝒪)}(X) ≤ ω₁` for metrizable spaces
[qagt-v28n1-p27-fedorchuk, Question 5.1, p. 23; Type A (ZFC)]. For every metrizable space `X`
and every class `𝒜` of open covers of `X` closed under taking open refinements, does Player TWO
have a winning strategy in `G_c^{ω₁}(𝒜, 𝒪)` whenever TWO has one of some ordinal length? -/
def FedorchukMetricSelectiveGameLengthLeOmegaOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (𝒜 : Set (Set (Set X))),
    MetrizableSpace X →
    (∀ 𝒰 ∈ 𝒜, (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ) →
    (∀ 𝒰 ∈ 𝒜, ∀ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) → ⋃₀ 𝒱 = univ → 𝒱 ∈ 𝒜) →
    (∃ γ : Ordinal.{0}, TwoWinsSelectiveGame γ 𝒜) →
    TwoWinsSelectiveGame (Ordinal.omega 1 : Ordinal.{0}) 𝒜

/-- Characterization of compacta with `tp_2(X) = ω + 1` as Pol's type spaces
[qagt-v28n1-p27-fedorchuk, Question 5.2, p. 23; Type A (ZFC)]. Must every compact metrizable
space `X` with `tp_2(X) = ω + 1` be a Pol's type space? -/
def FedorchukTpTwoOmegaPlusOneIsPolType : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X →
    TwoWinsSelectiveGame (Ordinal.omega0 + 1) (openCoversSizeLe 2 X) →
    ¬ TwoWinsSelectiveGame Ordinal.omega0 (openCoversSizeLe 2 X) →
    IsPolTypeSpace X

/-- Countable selective-game rank `tp_m(X) < ω₁` for `m-C`-spaces
[qagt-v28n1-p27-fedorchuk, Question 5.3, p. 23; Type A (ZFC)]. Does every `m-C`-space `X`
(`m ≥ 2`) satisfy `tp_m(X) < ω₁`? -/
def FedorchukMCSpaceHasCountableGameRank : Prop :=
  ∀ (m : ℕ) (X : Type) [TopologicalSpace X],
    2 ≤ m → IsMCSpace m X →
    ∃ γ : Ordinal.{0}, γ < (Ordinal.omega 1 : Ordinal.{0}) ∧
      TwoWinsSelectiveGame γ (openCoversSizeLe m X)

/-- Countable selective-game rank `tp_m(X) < ω₁` implies `S-m-C`
[qagt-v28n1-p27-fedorchuk, Question 5.4, p. 23; Type A (ZFC)]. Is every normal `T₁` space `X`
with `tp_m(X) < ω₁` (`m ≥ 2`) an `S-m-C`-space? -/
def FedorchukCountableGameRankImpliesSMCSpace : Prop :=
  ∀ (m : ℕ) (X : Type) [TopologicalSpace X],
    2 ≤ m → NormalSpace X → T1Space X →
    (∃ γ : Ordinal.{0}, γ < (Ordinal.omega 1 : Ordinal.{0}) ∧
      TwoWinsSelectiveGame γ (openCoversSizeLe m X)) →
    IsSMCSpace m X

/-- Closed `C`-maps onto weakly infinite-dimensional spaces
[qagt-v28n1-p27-fedorchuk, Question 6.1 (`C` and `wid` cases), p. 24; Type A (ZFC)]. If
`f : X → Y` is a closed continuous surjection from a countably paracompact normal `T₁` space `X`
onto a weakly infinite-dimensional space `Y` with `C`-space fibers, must `X` be a `C`-space? -/
def FedorchukClosedCMapOntoWidIsCSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    NormalSpace X → T1Space X → CountablyParacompactSpace X →
    IsWeaklyInfiniteDimensional Y → Continuous f → IsClosedMap f → Surjective f →
    (∀ y : Y, IsCSpace ↥(f ⁻¹' {y})) → IsCSpace X

/-- Product of an `m-C`-compactum and a weakly infinite-dimensional compactum
[qagt-v28n1-p27-fedorchuk, Question 6.2(2), p. 24; Type A (ZFC)]. If `X` is an `m-C` compactum
(`m ≥ 2`) and `Y` is a weakly infinite-dimensional compactum, must `X × Y` be weakly
infinite-dimensional? -/
def FedorchukProductMCAndWidCompacta : Prop :=
  ∀ (m : ℕ) (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    2 ≤ m → CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    IsMCSpace m X → IsWeaklyInfiniteDimensional Y → IsWeaklyInfiniteDimensional (X × Y)

/-- Finite-dimensional preimages of `m-C`-compacta
[qagt-v28n1-p27-fedorchuk, Question 6.3(1), p. 24; Type A (ZFC)]. If `f : X → Y` is a continuous
map between compact metrizable spaces with finite-dimensional fibers and `Y` is an `m-C`-space
(`m ≥ 2`), must `X` be an `m-C`-space? -/
def FedorchukFiniteDimMapOntoMCCompactum : Prop :=
  ∀ (m : ℕ) (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    2 ≤ m → CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    Continuous f → (∀ y : Y, ∃ d : ℕ, CoveringDimLe d ↥(f ⁻¹' {y})) →
    IsMCSpace m Y → IsMCSpace m X

/-- Finite-dimensional preimages of weakly infinite-dimensional compacta
[qagt-v28n1-p27-fedorchuk, Question 6.3(2), p. 24; Type A (ZFC)]. If `f : X → Y` is a continuous
map between compact metrizable spaces with finite-dimensional fibers and `Y` is weakly
infinite-dimensional, must `X` be weakly infinite-dimensional? -/
def FedorchukFiniteDimMapOntoWidCompactum : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    Continuous f → (∀ y : Y, ∃ d : ℕ, CoveringDimLe d ↥(f ⁻¹' {y})) →
    IsWeaklyInfiniteDimensional Y → IsWeaklyInfiniteDimensional X

/-- Hereditary weak infinite-dimensionality from `G_δ`-hereditary weak infinite-dimensionality
[qagt-v28n1-p27-fedorchuk, Question 6.4, p. 25; Type A (ZFC)]. If every `G_δ`-subset of a
hereditarily normal `T₁` space `X` is weakly infinite-dimensional, must every subset of `X` be
weakly infinite-dimensional? -/
def FedorchukGDeltaWidImpliesHereditarilyWid : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompletelyNormalSpace X → T1Space X →
    (∀ G : Set X, IsGδ G → IsWeaklyInfiniteDimensional ↥G) →
    ∀ A : Set X, IsWeaklyInfiniteDimensional ↥A

/-! ### Section 3: Sanchis, Problems on Bounded Subsets (`qagt-v28n1-p65-sanchis`) -/

/-- Existence of a `b_f`-space that is not a `b_r`-space
[qagt-v28n1-p65-sanchis, Question 2.3, p. 4; Type A (ZFC)]. Does there exist a Tychonoff
`b_f`-space that fails to be a `b_r`-space? -/
def SanchisBfSpaceNotBrSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsBfSpace X ∧ ¬ IsBrSpace X

/-- Existence of a `b_f`-topological group that is not a `b_r`-topological group
[qagt-v28n1-p65-sanchis, Question 2.4, p. 4; Type A (ZFC)]. Does there exist a Tychonoff
paratopological (or topological) group that is a `b_f`-space yet fails to be a `b_r`-space? -/
def SanchisBfGroupNotBrGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsParatopologicalGroup G ∧ IsBfSpace G ∧ ¬ IsBrSpace G

/-- Product of a locally bounded space with a `b_r`-space
[qagt-v28n1-p65-sanchis, Question 2.8, p. 5; Type A (ZFC)]. Let `X` be a locally bounded
Tychonoff space and `Y` a `b_r`-space such that `A × B` is bounded in `X × Y` for all bounded
`A ⊆ X` and `B ⊆ Y`. Must `X × Y` be a `b_r`-space? -/
def SanchisLocallyBoundedTimesBrIsBr : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → IsLocallyBoundedSpace X → IsBrSpace Y →
    (∀ (A : Set X) (B : Set Y), IsBoundedSubset A → IsBoundedSubset B →
      IsBoundedSubset (A ×ˢ B)) →
    IsBrSpace (X × Y)

/-- `p`-boundedness of bounded subsets in Tychonoff paratopological groups
[qagt-v28n1-p65-sanchis, Question 2.15 (part 1), p. 7; Type A (ZFC)]. Is every bounded subset
`B` of a Tychonoff paratopological group `G` `p`-bounded in `G` for every `p ∈ ω*`? -/
def SanchisParatopGroupBoundedIsPBounded : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (B : Set G) (p : BetaNatRemainder),
    T35Space G → IsParatopologicalGroup G → IsBoundedSubset B → IsPBoundedSubset p.val B

/-- Strong boundedness of bounded subsets in Tychonoff paratopological groups
[qagt-v28n1-p65-sanchis, Question 2.15 (part 2), p. 7; Type A (ZFC)]. Is every bounded subset
`B` of a Tychonoff paratopological group `G` strongly bounded in `G`? -/
def SanchisParatopGroupBoundedIsStronglyBounded : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (B : Set G),
    T35Space G → IsParatopologicalGroup G → IsBoundedSubset B → IsStronglyBoundedSubset B

/-- Arbitrary products of bounded subsets in Tychonoff paratopological groups
[qagt-v28n1-p65-sanchis, Question 2.16, p. 7; Type A (ZFC)]. If `B_i` is a bounded subset of a
Tychonoff paratopological group `G_i` for each `i ∈ I`, must `∏ B_i` be bounded in `∏ G_i`? -/
def SanchisParatopGroupProductBoundedSubsets : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)]
    (B : ∀ i, Set (G i)),
    (∀ i, T35Space (G i) ∧ IsParatopologicalGroup (G i) ∧ IsBoundedSubset (B i)) →
    IsBoundedSubset {x : (i : ι) → G i | ∀ i, x i ∈ B i}

/-- Square of a bounded subset in a Tychonoff paratopological group
[qagt-v28n1-p65-sanchis, Question 2.17, p. 7; Type A (ZFC)]. If `B` is a bounded subset of a
Tychonoff paratopological group `G`, must `B × B` be bounded in `G × G`? -/
def SanchisParatopGroupSquareBoundedSubset : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (B : Set G),
    T35Space G → IsParatopologicalGroup G → IsBoundedSubset B → IsBoundedSubset (B ×ˢ B)

/-- Characterization of strongly `C`-compact subsets via products with pseudocompact spaces
[qagt-v28n1-p65-sanchis, Question 2.20, p. 8; Type A (ZFC)]. Is a `C`-compact subset `B` of a
Tychonoff space `X` strongly `C`-compact if and only if `B × P` is `C`-compact in `X × P` for
every pseudocompact Tychonoff space `P`? -/
def SanchisStronglyCCompactViaPseudocompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (B : Set X),
    T35Space X → IsCCompactSubset B →
    (IsStronglyCCompactSubset B ↔
      ∀ (P : Type) [TopologicalSpace P], T35Space P → PseudocompactSpace P →
        IsCCompactSubset (B ×ˢ (univ : Set P)))

/-- Bounded product of two `C`-compact subsets is `C`-compact
[qagt-v28n1-p65-sanchis, Question 2.21, p. 8; Type A (ZFC)]. If `A ⊆ X` and `B ⊆ Y` are
`C`-compact subsets of Tychonoff spaces and `A × B` is bounded in `X × Y`, must `A × B` be
`C`-compact in `X × Y`? -/
def SanchisBoundedProductOfCCompactIsCCompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (A : Set X) (B : Set Y),
    T35Space X → T35Space Y → IsCCompactSubset A → IsCCompactSubset B →
    IsBoundedSubset (A ×ˢ B) → IsCCompactSubset (A ×ˢ B)

/-- Equivalence of strong `C`-compactness with `C`-compactness plus strong boundedness
[qagt-v28n1-p65-sanchis, Question 2.22, p. 8; Type A (ZFC)]. Is every subset `B` of a Tychonoff
space `X` that is both `C`-compact and strongly bounded necessarily strongly `C`-compact? -/
def SanchisCCompactAndStronglyBoundedIsStronglyCCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (B : Set X),
    T35Space X → IsCCompactSubset B → IsStronglyBoundedSubset B → IsStronglyCCompactSubset B

/-- Property `(b)` without property `(c)`
[qagt-v28n1-p65-sanchis, Question 2.24, p. 9; Type A (ZFC)]. Does there exist a Tychonoff space
with property `(b)` that fails to have property `(c)`? -/
def SanchisPropertyBWithoutPropertyC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), HasPropertyB X ∧ ¬ HasPropertyC X

/-- Property `(c)` without property `(b)`
[qagt-v28n1-p65-sanchis, Question 2.25, p. 9; Type A (ZFC)]. Does there exist a Tychonoff space
with property `(c)` that fails to have property `(b)`? -/
def SanchisPropertyCWithoutPropertyB : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), HasPropertyC X ∧ ¬ HasPropertyB X

/-- Arbitrary products of strongly `C`-compact subsets
[qagt-v28n1-p65-sanchis, Question 2.26, p. 9; Type A (ZFC)]. If `C_i` is a strongly `C`-compact
subset of a Tychonoff space `X_i` for each `i ∈ I`, must `∏ C_i` be strongly `C`-compact in
`∏ X_i`? -/
def SanchisProductOfStronglyCCompactSubsets : Prop :=
  ∀ (ι : Type) (X : ι → Type) [∀ i, TopologicalSpace (X i)] (C : ∀ i, Set (X i)),
    (∀ i, T35Space (X i) ∧ IsStronglyCCompactSubset (C i)) →
    IsStronglyCCompactSubset {x : (i : ι) → X i | ∀ i, x i ∈ C i}

/-- Strong `C`-compactness of `C`-compact subsets in paratopological groups
[qagt-v28n1-p65-sanchis, Question 2.29, p. 9; Type A (ZFC)]. Is every `C`-compact subset of a
Tychonoff paratopological group strongly `C`-compact? -/
def SanchisParatopGroupCCompactIsStronglyCCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (B : Set G),
    T35Space G → IsParatopologicalGroup G → IsCCompactSubset B → IsStronglyCCompactSubset B

/-- Arbitrary products of `C`-compact subsets in paratopological groups
[qagt-v28n1-p65-sanchis, Question 2.30, p. 9; Type A (ZFC)]. If `B_i` is a `C`-compact subset of
a Tychonoff paratopological group `G_i` for each `i ∈ I`, must `∏ B_i` be `C`-compact in
`∏ G_i`? -/
def SanchisParatopGroupProductCCompactSubsets : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)]
    (B : ∀ i, Set (G i)),
    (∀ i, T35Space (G i) ∧ IsParatopologicalGroup (G i) ∧ IsCCompactSubset (B i)) →
    IsCCompactSubset {x : (i : ι) → G i | ∀ i, x i ∈ B i}

/-- Glicksberg closure formula for bounded products of bounded subsets
[qagt-v28n1-p65-sanchis, Question 3.3, p. 11; Type A (ZFC)]. If `A ⊆ X` and `B ⊆ Y` are bounded
subsets of Tychonoff spaces such that `A × B` is bounded in `X × Y`, must
`cl_{β(X × Y)}(A × B) = cl_{βX} A × cl_{βY} B` hold? -/
def SanchisGlicksbergEqualityForBoundedProducts : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (A : Set X) (B : Set Y),
    T35Space X → T35Space Y → IsBoundedSubset A → IsBoundedSubset B →
    IsBoundedSubset (A ×ˢ B) → SatisfiesGlicksbergProd A B

/-- Glicksberg closure formula for a bounded subset of a paratopological group and any space
[qagt-v28n1-p65-sanchis, Question 3.6, p. 11; Type A (ZFC)]. If `A` is a bounded subset of a
Tychonoff paratopological group `G`, does `cl_{β(G × Y)}(A × B) = cl_{βG} A × cl_{βY} B` hold
for every Tychonoff space `Y` and bounded subset `B ⊆ Y`? -/
def SanchisGlicksbergParatopGroupTimesSpace : Prop :=
  ∀ (G Y : Type) [Group G] [TopologicalSpace G] [TopologicalSpace Y] (A : Set G) (B : Set Y),
    T35Space G → IsParatopologicalGroup G → T35Space Y →
    IsBoundedSubset A → IsBoundedSubset B → SatisfiesGlicksbergProd A B

/-- Glicksberg closure formula for bounded subsets of two paratopological groups
[qagt-v28n1-p65-sanchis, Question 3.7, p. 11; Type A (ZFC)]. If `A ⊆ G` and `B ⊆ H` are bounded
subsets of Tychonoff paratopological groups, must
`cl_{β(G × H)}(A × B) = cl_{βG} A × cl_{βH} B` hold? -/
def SanchisGlicksbergTwoParatopGroups : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
    (A : Set G) (B : Set H),
    T35Space G → IsParatopologicalGroup G → T35Space H → IsParatopologicalGroup H →
    IsBoundedSubset A → IsBoundedSubset B → SatisfiesGlicksbergProd A B

/-- Infinite-product Glicksberg closure formula for paratopological groups
[qagt-v28n1-p65-sanchis, Question 3.11, p. 13; Type A (ZFC)]. If `A_i` is a bounded subset of a
Tychonoff paratopological group `G_i` for each `i ∈ I`, does
`cl_{β(∏ G_i)}(∏ A_i) = ∏ cl_{βG_i} A_i` hold? -/
def SanchisGlicksbergInfiniteProductParatopGroups : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)]
    (A : ∀ i, Set (G i)),
    (∀ i, T35Space (G i) ∧ IsParatopologicalGroup (G i) ∧ IsBoundedSubset (A i)) →
    SatisfiesGlicksbergPi A

/-- Infinite-product Glicksberg closure formula for bounded products
[qagt-v28n1-p65-sanchis, Question 3.12, p. 13; Type A (ZFC)]. If `A_i` is bounded in a Tychonoff
space `X_i` for each `i ∈ I` and `∏ A_i` is bounded in `∏ X_i`, must
`cl_{β(∏ X_i)}(∏ A_i) = ∏ cl_{βX_i} A_i` hold? -/
def SanchisGlicksbergInfiniteBoundedProduct : Prop :=
  ∀ (ι : Type) (X : ι → Type) [∀ i, TopologicalSpace (X i)] (A : ∀ i, Set (X i)),
    (∀ i, T35Space (X i) ∧ IsBoundedSubset (A i)) →
    IsBoundedSubset {x : (i : ι) → X i | ∀ i, x i ∈ A i} →
    SatisfiesGlicksbergPi A

/-! ### Section 4: Al-Zoubi, `α`-Local Finiteness (`qagt-v28n1-p81-al-zoubi`) -/

/-- `α`-closed subspaces of `αα`-paracompact spaces
[qagt-v28n1-p81-al-zoubi, Question 3.10, p. 7; Type A (ZFC)]. Is every `α`-closed subspace of an
`αα`-paracompact space `αα`-paracompact? -/
def AlZoubiAlphaClosedSubspaceOfAlphaAlphaParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (A : Set X),
    IsAlphaAlphaParacompact X → IsAlphaClosed A → IsAlphaAlphaParacompact ↥A

/-! ### Section 5: Fedorchuk, Dimensions Modulo Complexes III (`qagt-v28n2-p109-fedorchuk`) -/

/-- Coincidence of `tr-L_τ-Ind` and `tr-L-Ind` on arbitrary normal spaces
[qagt-v28n2-p109-fedorchuk, Question 2.1, p. 8; Type A (ZFC)]. Does
`tr-K-Ind X = tr-|K|-Ind X` hold for every normal `T₁` space `X` and every finite simplicial
complex `K`? -/
def FedorchukTriangulationTrIndEqualsPolyhedronTrInd : Prop :=
  ∀ (m : ℕ) (K : Set (Finset (Fin m))) (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    IsSimplicialComplex m K → NormalSpace X → T1Space X →
    (TrKIndLe α K X ↔ TrLIndLe α ↥(GeomRealization K) X)

/-- Stabilization of `tr-Ind_m` implying `tr-Ind = tr-Ind_∞`
[qagt-v28n2-p109-fedorchuk, Question 2.3, p. 9; Type A (ZFC)]. If a compact metrizable space `X`
satisfies `tr-Ind_m X = tr-Ind_{m+1} X` for all `m ≥ 2`, must `tr-Ind X = tr-Ind_∞ X` hold? -/
def FedorchukTrIndMStabilizationImpliesTrIndInfty : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X →
    (∀ m : ℕ, 2 ≤ m → ∀ α : Ordinal.{0},
      TransfiniteIndMLe m α X ↔ TransfiniteIndMLe (m + 1) α X) →
    ∀ α : Ordinal.{0}, TransfiniteLargeIndLe α X ↔ TransfiniteIndInftyLe α X

/-- Supremum formula for `tr-𝒦-Ind` over a class of simplicial complexes
[qagt-v28n2-p109-fedorchuk, Question 3.1, p. 10; Type A (ZFC)]. For every nonempty class `𝒦` of
finite simplicial complexes and normal `T₁` space `X`, does `sup {tr-K-Ind X : K ∈ 𝒦} ≤ α` imply
`tr-𝒦-Ind X ≤ α`? -/
def FedorchukClassTrKIndEqualsSupremum : Prop :=
  ∀ (ι : Type) (m : ι → ℕ) (K : ∀ i, Set (Finset (Fin (m i))))
    (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    Nonempty ι → (∀ i, IsSimplicialComplex (m i) (K i)) → NormalSpace X → T1Space X →
    (∀ i, TrKIndLe α (K i) X) → ClassTrKIndLe α m K X

/-- Supremum formula for `tr-ℒ-Ind` over a class of ANR-compacta
[qagt-v28n2-p109-fedorchuk, Question 3.2, p. 10; Type A (ZFC)]. For every nonempty class `ℒ` of
ANR-compacta and normal `T₁` space `X`, does `sup {tr-L-Ind X : L ∈ ℒ} ≤ α` imply
`tr-ℒ-Ind X ≤ α`? -/
def FedorchukClassTrLIndEqualsSupremum : Prop :=
  ∀ (ι : Type) (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i))
    (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    Nonempty ι → (∀ i, @IsANRCompact (L i) (tL i)) → NormalSpace X → T1Space X →
    (∀ i, @TrLIndLe α (L i) (tL i) X _) → ClassTrLIndLe α L tL X

/-- Monotonicity of `tr-L-Ind` under homotopy domination on arbitrary normal spaces
[qagt-v28n2-p109-fedorchuk, Question 3.3, p. 10; Type A (ZFC)]. If `L₁ ≤_h L₂` for ANR-compacta,
does `tr-L₁-Ind X ≤ tr-L₂-Ind X` hold for every normal `T₁` space `X`? -/
def FedorchukHomotopyDominatedMonotoneTrLInd : Prop :=
  ∀ (L₁ L₂ X : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] [TopologicalSpace X]
    (α : Ordinal.{0}),
    IsANRCompact L₁ → IsANRCompact L₂ → IsHomotopyDominated L₁ L₂ →
    NormalSpace X → T1Space X → TrLIndLe α L₂ X → TrLIndLe α L₁ X

/-- Coincidence of `tr-L-Ind` with `tr-Ind` for disconnected ANR-compacta
[qagt-v28n2-p109-fedorchuk, Question 3.4, p. 12; Type A (ZFC)]. Does `tr-L-Ind X = tr-Ind X`
hold for every normal `T₁` space `X` whenever `L` is a disconnected ANR-compactum? -/
def FedorchukDisconnectedTrLIndEqualsTrInd : Prop :=
  ∀ (L X : Type) [TopologicalSpace L] [TopologicalSpace X] (α : Ordinal.{0}),
    IsANRCompact L → ¬ ConnectedSpace L → NormalSpace X → T1Space X →
    (TrLIndLe α L X ↔ TransfiniteLargeIndLe α X)

/-- Equality of `tr-I`-complexes and `tr-I`-polyhedra
[qagt-v28n2-p109-fedorchuk, Question 3.5, p. 12; Type A (ZFC)]. Is every finite simplicial
complex `K` whose geometric realization is a `tr-I`-polyhedron also a `tr-I`-complex? -/
def FedorchukTrIComplexEqualsTrIPolyhedron : Prop :=
  ∀ (m : ℕ) (K : Set (Finset (Fin m))),
    IsSimplicialComplex m K → IsTrIPolyhedron ↥(GeomRealization K) → IsTrIComplex K

/-- Class condition for `tr-𝒦-Ind < ∞ → tr-Ind < ∞` forces a `tr-I`-complex member
[qagt-v28n2-p109-fedorchuk, Question 3.6, p. 13; Type A (ZFC)]. If a nonempty class `𝒦` of
finite simplicial complexes satisfies `tr-𝒦-Ind X < ∞ → tr-Ind X < ∞` for every normal `T₁`
space `X`, must `𝒦` contain a `tr-I`-complex? -/
def FedorchukTrClassComplexContainsTrIComplex : Prop :=
  ∀ (ι : Type) (m : ι → ℕ) (K : ∀ i, Set (Finset (Fin (m i)))),
    Nonempty ι → (∀ i, IsSimplicialComplex (m i) (K i)) →
    (∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
      (∃ α : Ordinal.{0}, ClassTrKIndLe α m K X) →
      ∃ β : Ordinal.{0}, TransfiniteLargeIndLe β X) →
    ∃ i : ι, IsTrIComplex (K i)

/-- Class condition for `tr-ℒ-Ind < ∞ → tr-Ind < ∞` forces a `tr-I`-polyhedron member
[qagt-v28n2-p109-fedorchuk, Question 3.7, p. 13; Type A (ZFC)]. If a nonempty class `ℒ` of
compact polyhedra satisfies `tr-ℒ-Ind X < ∞ → tr-Ind X < ∞` for every normal `T₁` space `X`,
must `ℒ` contain a `tr-I`-polyhedron? -/
def FedorchukTrClassPolyhedronContainsTrIPolyhedron : Prop :=
  ∀ (ι : Type) (L : ι → Type) (tL : ∀ i, TopologicalSpace (L i)),
    Nonempty ι → (∀ i, @IsCompactPolyhedron (L i) (tL i)) →
    (∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
      (∃ α : Ordinal.{0}, ClassTrLIndLe α L tL X) →
      ∃ β : Ordinal.{0}, TransfiniteLargeIndLe β X) →
    ∃ i : ι, @IsTrIPolyhedron (L i) (tL i)

/-- Inclusion `I-c ⊆ tr-I-c` for simplicial complexes
[qagt-v28n2-p109-fedorchuk, Question 3.9, p. 13; Type A (ZFC)]. Is every `I`-complex also a
`tr-I`-complex? -/
def FedorchukIComplexSubsetTrIComplex : Prop :=
  ∀ (m : ℕ) (K : Set (Finset (Fin m))),
    IsSimplicialComplex m K → IsIComplex K → IsTrIComplex K

/-- Inclusion `tr-I-c ⊆ I-c` for simplicial complexes
[qagt-v28n2-p109-fedorchuk, Question 3.10, p. 13; Type A (ZFC)]. Is every `tr-I`-complex also an
`I`-complex? -/
def FedorchukTrIComplexSubsetIComplex : Prop :=
  ∀ (m : ℕ) (K : Set (Finset (Fin m))),
    IsSimplicialComplex m K → IsTrIComplex K → IsIComplex K

/-- Inclusion `I-p ⊆ tr-I-p` for compact polyhedra
[qagt-v28n2-p109-fedorchuk, Question 3.12, p. 13; Type A (ZFC)]. Is every `I`-polyhedron also a
`tr-I`-polyhedron? -/
def FedorchukIPolyhedronSubsetTrIPolyhedron : Prop :=
  ∀ (L : Type) [TopologicalSpace L],
    IsCompactPolyhedron L → IsIPolyhedron L → IsTrIPolyhedron L

/-- Inclusion `tr-I-p ⊆ I-p` for compact polyhedra
[qagt-v28n2-p109-fedorchuk, Question 3.13, p. 13; Type A (ZFC)]. Is every `tr-I`-polyhedron also
an `I`-polyhedron? -/
def FedorchukTrIPolyhedronSubsetIPolyhedron : Prop :=
  ∀ (L : Type) [TopologicalSpace L],
    IsCompactPolyhedron L → IsTrIPolyhedron L → IsIPolyhedron L

/-- Converse comparison between `L-wid` inclusions and `tr-L-dim` inequalities
[qagt-v28n2-p109-fedorchuk, Question 4.1, p. 19; Type A (ZFC)]. If `L₂-wid ⊆ L₁-wid` for
compact polyhedra `L₁, L₂`, does `tr-L₁-dim X ≤ tr-L₂-dim X` hold for every normal `T₁` space? -/
def FedorchukWidInclusionImpliesTrLDimInequality : Prop :=
  ∀ (L₁ L₂ : Type) [TopologicalSpace L₁] [TopologicalSpace L₂],
    IsCompactPolyhedron L₁ → IsCompactPolyhedron L₂ →
    (∀ (Y : Type) [TopologicalSpace Y], IsLWid L₂ Y → IsLWid L₁ Y) →
    ∀ (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
      NormalSpace X → T1Space X → TrLDimLe α L₂ X → TrLDimLe α L₁ X

/-- Equality `tr-(L₁ × L₂)-dim = tr-(L₁ ∨ L₂)-dim`
[qagt-v28n2-p109-fedorchuk, Question 4.2, p. 21; Type A (ZFC)]. For pointed compact polyhedra
`(L₁, x₁)` and `(L₂, x₂)` and every normal `T₁` space `X`, does
`tr-(L₁ × L₂)-dim X = tr-(L₁ ∨ L₂)-dim X` hold? -/
def FedorchukTrProductDimEqualsTrWedgeDim : Prop :=
  ∀ (L₁ L₂ X : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] [TopologicalSpace X]
    (x₁ : L₁) (x₂ : L₂) (α : Ordinal.{0}),
    IsCompactPolyhedron L₁ → IsCompactPolyhedron L₂ → NormalSpace X → T1Space X →
    (TrLDimLe α (L₁ × L₂) X ↔ TrLDimLe α (WedgeAt L₁ L₂ x₁ x₂) X)

/-- Inequality `tr-(L₁ ∗ L₂)-dim X ≤ tr-L₁-dim X` for joins of polyhedra
[qagt-v28n2-p109-fedorchuk, Question 4.3, p. 21; Type A (ZFC)]. For all compact polyhedra
`L₁, L₂` and every normal `T₁` space `X`, does `tr-(L₁ ∗ L₂)-dim X ≤ tr-L₁-dim X` hold? -/
def FedorchukTrJoinDimLeFactorTrDim : Prop :=
  ∀ (L₁ L₂ X : Type) [t₁ : TopologicalSpace L₁] [t₂ : TopologicalSpace L₂] [TopologicalSpace X]
    (α : Ordinal.{0}),
    IsCompactPolyhedron L₁ → IsCompactPolyhedron L₂ → NormalSpace X → T1Space X →
    TrLDimLe α L₁ X → @TrLDimLe α (TopJoin L₁ L₂) (topJoinTop t₁ t₂) X _

/-- Suspension inequality `tr-Σ(L)-dim X ≤ tr-L-dim X`
[qagt-v28n2-p109-fedorchuk, Question 4.4, p. 22; Type A (ZFC)]. For every compact polyhedron `L`
and normal `T₁` space `X`, does `tr-Σ(L)-dim X ≤ tr-L-dim X` hold? -/
def FedorchukTrSuspensionDimLeTrDim : Prop :=
  ∀ (L X : Type) [tL : TopologicalSpace L] [TopologicalSpace X] (α : Ordinal.{0}),
    IsCompactPolyhedron L → NormalSpace X → T1Space X →
    TrLDimLe α L X → @TrLDimLe α (TopSuspension L) (topSuspensionTop tL) X _

/-- Extension preorder reverses `tr-L-dim` on compact metrizable spaces
[qagt-v28n2-p109-fedorchuk, Question 4.5, p. 22; Type A (ZFC)]. If `ext(L₁) ≤ ext(L₂)` for
compact polyhedra, does `tr-L₂-dim X ≤ tr-L₁-dim X` hold for every compact metrizable `X`? -/
def FedorchukExtPreorderReversesTrLDim : Prop :=
  ∀ (L₁ L₂ X : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] [TopologicalSpace X]
    (α : Ordinal.{0}),
    IsCompactPolyhedron L₁ → IsCompactPolyhedron L₂ → ExtLe L₁ L₂ →
    CompactSpace X → MetrizableSpace X → TrLDimLe α L₁ X → TrLDimLe α L₂ X

/-- Extension equivalence implies equality of `tr-L-dim` on compact metrizable spaces
[qagt-v28n2-p109-fedorchuk, Question 4.6, p. 22; Type A (ZFC)]. If `ext(L₁) = ext(L₂)` for
compact polyhedra, does `tr-L₁-dim X = tr-L₂-dim X` hold for every compact metrizable `X`? -/
def FedorchukExtEquivPreservesTrLDim : Prop :=
  ∀ (L₁ L₂ X : Type) [TopologicalSpace L₁] [TopologicalSpace L₂] [TopologicalSpace X]
    (α : Ordinal.{0}),
    IsCompactPolyhedron L₁ → IsCompactPolyhedron L₂ → ExtLe L₁ L₂ → ExtLe L₂ L₁ →
    CompactSpace X → MetrizableSpace X → (TrLDimLe α L₁ X ↔ TrLDimLe α L₂ X)

/-- Hurewicz-type mapping inequality for `tr-L-dim` on compacta
[qagt-v28n2-p109-fedorchuk, Question 4.7, p. 23; Type A (ZFC)]. If `f : X → Y` is a continuous
map between compact metrizable spaces with `L-dim f⁻¹(y) ≤ n` for all `y ∈ Y`, does
`tr-L-dim X ≤ tr-L-dim Y + n` hold? -/
def FedorchukTrLDimMapInequalityCompacta : Prop :=
  ∀ (L X Y : Type) [TopologicalSpace L] [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (n : ℕ) (α : Ordinal.{0}),
    IsCompactPolyhedron L → CompactSpace X → MetrizableSpace X →
    CompactSpace Y → MetrizableSpace Y → Continuous f →
    (∀ y : Y, LDimLe n L ↥(f ⁻¹' {y})) → TrLDimLe α L Y → TrLDimLe (α + (n : Ordinal.{0})) L X

/-- Product inequality `tr-L-dim(X × Y) ≤ tr-L-dim Y + n` when `L-dim X ≤ n`
[qagt-v28n2-p109-fedorchuk, Question 4.8, p. 23; Type A (ZFC)]. For compact metrizable spaces
`X, Y` and a compact polyhedron `L`, if `L-dim X ≤ n`, does `tr-L-dim(X × Y) ≤ tr-L-dim Y + n`? -/
def FedorchukTrLDimProductLDimFactor : Prop :=
  ∀ (L X Y : Type) [TopologicalSpace L] [TopologicalSpace X] [TopologicalSpace Y]
    (n : ℕ) (α : Ordinal.{0}),
    IsCompactPolyhedron L → CompactSpace X → MetrizableSpace X →
    CompactSpace Y → MetrizableSpace Y →
    LDimLe n L X → TrLDimLe α L Y → TrLDimLe (α + (n : Ordinal.{0})) L (X × Y)

/-- Product inequality `tr-L-dim(X × Y) ≤ tr-L-dim Y + n` when `dim X ≤ n`
[qagt-v28n2-p109-fedorchuk, Question 4.9, p. 23; Type A (ZFC)]. For compact metrizable spaces
`X, Y` and a compact polyhedron `L`, if `dim X ≤ n`, does `tr-L-dim(X × Y) ≤ tr-L-dim Y + n`? -/
def FedorchukTrLDimProductDimFactor : Prop :=
  ∀ (L X Y : Type) [TopologicalSpace L] [TopologicalSpace X] [TopologicalSpace Y]
    (n : ℕ) (α : Ordinal.{0}),
    IsCompactPolyhedron L → CompactSpace X → MetrizableSpace X →
    CompactSpace Y → MetrizableSpace Y →
    CoveringDimLe n X → TrLDimLe α L Y → TrLDimLe (α + (n : Ordinal.{0})) L (X × Y)

/-- Product with the unit interval for `tr-L-dim`
[qagt-v28n2-p109-fedorchuk, Question 4.10, p. 23; Type A (ZFC)]. For every compact metrizable
space `X` and compact polyhedron `L`, does `tr-L-dim(X × [0, 1]) ≤ tr-L-dim X + 1` hold? -/
def FedorchukTrLDimProductInterval : Prop :=
  ∀ (L X : Type) [TopologicalSpace L] [TopologicalSpace X] (α : Ordinal.{0}),
    IsCompactPolyhedron L → CompactSpace X → MetrizableSpace X →
    TrLDimLe α L X → TrLDimLe (α + 1) L (X × unitInterval)

/-! ### Section 6: Arhangel'skii & Thompson, Cleavability (`qagt-v28n2-p133-arhangelskii`) -/

/-- Cleavability over `ℝ` versus 2-open cleavability over `ℝ`
[qagt-v28n2-p133-arhangelskii, Question 1, p. 3; Type A (ZFC)]. Is every topological space that
is cleavable over `ℝ` also 2-open cleavable over `ℝ`? -/
def ArhangelskiiThompsonCleavableOverRealIsTwoOpenCleavable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsCleavableOver X ℝ → IsNOpenCleavableOver 2 X ℝ

/-- Cleavability over `ℝ` versus 3-point cleavability over `ℝ`
[qagt-v28n2-p133-arhangelskii, Question 2, p. 3; Type A (ZFC)]. Is every topological space that
is cleavable over `ℝ` also 3-point cleavable over `ℝ`? -/
def ArhangelskiiThompsonCleavableOverRealIsThreePointCleavable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsCleavableOver X ℝ → IsNPointCleavableOver 3 X ℝ

/-- Tychonoff space containing a pratriangle and cleavable over `ℝ`
[qagt-v28n2-p133-arhangelskii, Question 3, p. 4; Type A (ZFC)]. Does there exist a Tychonoff
space that contains a pratriangle yet is cleavable over `ℝ`? -/
def ArhangelskiiThompsonTychonoffPratriangleCleavableOverReal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ ContainsPratriangle X ∧ IsCleavableOver X ℝ

/-- Compact connected metrizable spaces 4-point cleavable over the simple triod
[qagt-v28n2-p133-arhangelskii, Question 4, p. 10; Type A (ZFC)]. Must every compact connected
metrizable space that is 4-point cleavable over the simple triod embed into the simple triod? -/
def ArhangelskiiThompsonFourPointCleavableOverTriodEmbeds : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → ConnectedSpace X → MetrizableSpace X →
    IsNPointCleavableOver 4 X ↥SimpleTriod → ∃ e : X → ↥SimpleTriod, IsEmbedding e

/-- Compact Hausdorff spaces cleavable over the simple triod
[qagt-v28n2-p133-arhangelskii, Question 5, p. 10; Type A (ZFC)]. Must every compact Hausdorff
space that is cleavable over the simple triod embed into the simple triod? -/
def ArhangelskiiThompsonCompactCleavableOverTriodEmbeds : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsCleavableOver X ↥SimpleTriod →
    ∃ e : X → ↥SimpleTriod, IsEmbedding e

/-! ### Section 7: F. Lin & S. Lin, Uniform Bases at Non-Isolated Points (`qagt-v28n2-p147-lin`) -/

/-- Inverse preservation of uniform bases at non-isolated points under open-closed finite-to-one
maps [qagt-v28n2-p147-lin, Question 3.5, p. 8; Type A (ZFC)]. If `f : X → Y` is an open, closed,
finite-to-one continuous surjection between regular `T₁` spaces and `Y` has a uniform base at
non-isolated points, must `X` have a uniform base at non-isolated points? -/
def LinLinOpenClosedFiniteToOneInverseUniformBase : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    RegularSpace X → T1Space X → RegularSpace Y → T1Space Y →
    Continuous f → IsOpenMap f → IsClosedMap f → Surjective f →
    (∀ y : Y, (f ⁻¹' {y}).Finite) → HasUniformBaseAtNonIsolated Y →
    HasUniformBaseAtNonIsolated X

/-- Perfect preimages with `G_δ`-diagonals of spaces with a uniform base at non-isolated points
[qagt-v28n2-p147-lin, Question 3.14, p. 10; Type A (ZFC)]. If `f : X → Y` is a perfect map from
a regular `T₁` space `X` with a `G_δ`-diagonal onto a space `Y` with a uniform base at
non-isolated points, must `X` have a uniform base at non-isolated points? -/
def LinLinPerfectPreimageGDeltaDiagonalUniformBase : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    RegularSpace X → T1Space X → HasGDeltaDiagonal X →
    IsPerfectMap f → HasUniformBaseAtNonIsolated Y → HasUniformBaseAtNonIsolated X

/-! ### Section 8: Matveev, Projectively Rothberger Spaces (`qagt-v28n2-p157-matveev`) -/

/-- Pure atomicity of regular `σ`-finite Borel measures on projectively Rothberger spaces
[qagt-v28n2-p157-matveev, Question 5, p. 4; Type A (ZFC)]. Is every regular finite (equivalently
`σ`-finite) Borel measure on a projectively Rothberger Tychonoff space purely atomic? -/
def MatveevProjectivelyRothbergerBorelMeasurePurelyAtomic : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (μ : Set X → ℝ),
    IsProjectivelyRothberger X → IsRegularFiniteBorelMeasure μ → IsPurelyAtomicBorelMeasure μ

/-! ### Section 9: Porter, Monotone Neighborhood Assignment Properties (`qagt-v28n2-p161-porter`) -/

/-- Character bound for monotonically dually countable GO-spaces
[qagt-v28n2-p161-porter, Question 7, p. 3; Type A (ZFC)]. Does there exist a monotonically dually
countable GO-space (in particular a LOTS) of character at least `ℵ₂`? -/
def PorterMonotonicallyDuallyCountableGOCharGeAlephTwo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGOSpace X ∧ IsMonotonicallyDuallyCountable X ∧
    (Cardinal.aleph 2 : Cardinal.{0}) ≤ topCharacter X

/-- Monotone dual countability of separable metrizable spaces
[qagt-v28n2-p161-porter, Question 8(1), p. 4; Type A (ZFC)]. Is every separable metrizable space
monotonically dually countable in ZFC? -/
def PorterSeparableMetricMonotonicallyDuallyCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    SeparableSpace X → MetrizableSpace X → IsMonotonicallyDuallyCountable X

/-- Monotone dual countability of first-countable Lindelöf spaces
[qagt-v28n2-p161-porter, Question 8(2), p. 4; Type A (ZFC)]. Is every regular `T₁`
first-countable Lindelöf space monotonically dually countable in ZFC? -/
def PorterFirstCountableLindelofMonotonicallyDuallyCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → FirstCountableTopology X → LindelofSpace X →
    IsMonotonicallyDuallyCountable X

/-- Monotone dual countability of the Sorgenfrey line
[qagt-v28n2-p161-porter, Question 8(3), p. 4; Type A (ZFC)]. Is the Sorgenfrey line
monotonically dually countable in ZFC? -/
def PorterSorgenfreyLineMonotonicallyDuallyCountable : Prop :=
  IsMonotonicallyDuallyCountable TopologyByExample.SorgenfreyLine

/-- Monotone dual countability of the space of irrationals
[qagt-v28n2-p161-porter, Question 8(4), p. 4; Type A (ZFC)]. Is the Baire space `ℕ → ℕ`
(homeomorphic to the irrationals) monotonically dually countable in ZFC? -/
def PorterIrrationalsMonotonicallyDuallyCountable : Prop :=
  IsMonotonicallyDuallyCountable (ℕ → ℕ)

/-- Monotone dual countability of the Alexandroff double arrow space
[qagt-v28n2-p161-porter, Question 8(5), p. 4; Type A (ZFC)]. Is the Alexandroff double arrow
space monotonically dually countable in ZFC? -/
def PorterDoubleArrowMonotonicallyDuallyCountable : Prop :=
  IsMonotonicallyDuallyCountable TopologyByExample.DoubleArrow

/-- Monotone dual countability of the Cantor set (equivalently `[0, 1]` and compact metric
spaces) [qagt-v28n2-p161-porter, Question 9, p. 4; Type A (ZFC)]. Is the Cantor set `2^ω`
(equivalently `[0, 1]` or every compact metrizable space) monotonically dually countable in ZFC? -/
def PorterCantorSetMonotonicallyDuallyCountable : Prop :=
  IsMonotonicallyDuallyCountable (ℕ → Bool)

/-- Monotone dual countability of separable GO-spaces
[qagt-v28n2-p161-porter, Question 10(1), p. 4; Type A (ZFC)]. Is every separable GO-space
monotonically dually countable in ZFC? -/
def PorterSeparableGOMonotonicallyDuallyCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsGOSpace X → SeparableSpace X → IsMonotonicallyDuallyCountable X

/-- Monotone dual countability of the lexicographic square of `[0, 1]`
[qagt-v28n2-p161-porter, Question 10(2), p. 4; Type A (ZFC)]. Is the lexicographic square of the
unit interval monotonically dually countable in ZFC? -/
def PorterLexicographicSquareMonotonicallyDuallyCountable : Prop :=
  IsMonotonicallyDuallyCountable TopologyByExample.LexicographicSquare

/-- Monotonically dually countable spaces as countably monotonically D-spaces
[qagt-v28n2-p161-porter, Question 13(1), p. 5; Type A (ZFC)]. Is every regular `T₁`
monotonically dually countable space a countably monotonically D-space? -/
def PorterMonotonicallyDuallyCountableIsCountablyMonotonicallyD : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsMonotonicallyDuallyCountable X →
    IsCountablyMonotonicallyDSpace X

/-- Countable spaces as countably monotonically D-spaces
[qagt-v28n2-p161-porter, Question 13(2), p. 5; Type A (ZFC)]. Is every countable regular `T₁`
space a countably monotonically D-space? -/
def PorterCountableSpaceIsCountablyMonotonicallyD : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → Countable X → IsCountablyMonotonicallyDSpace X

/-- Monotonically dually countable spaces as D-spaces
[qagt-v28n2-p161-porter, Question 14, p. 5; Type A (ZFC)]. Is every regular `T₁` monotonically
dually countable space a D-space? -/
def PorterMonotonicallyDuallyCountableIsDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsMonotonicallyDuallyCountable X → IsDSpace X

/-! ### Section 10: Arhangel'skii, Homogeneous Compact Products (`qagt-v28n2-p167-arhangel-skii`) -/

/-- Universal homogeneous zero-dimensional compact factor `B(τ)` of weight `τ`
[qagt-v28n2-p167-arhangel-skii, Problem 1, p. 1; Type A (ZFC)]. For every uncountable cardinal
`τ`, does there exist a nonempty zero-dimensional homogeneous compact Hausdorff space `B` such
that `B × Y` is homogeneous for every nonempty zero-dimensional compact Hausdorff `Y` of weight
at most `τ`? -/
def ArhangelskiiUniversalHomogeneousZeroDimFactor : Prop :=
  ∀ κ : Cardinal.{0}, ℵ₀ < κ →
    ∃ (B : Type) (_ : TopologicalSpace B),
      Nonempty B ∧ CompactSpace B ∧ T2Space B ∧ ZeroDimensionalSpace B ∧ IsHomogeneousSpace B ∧
      ∀ (Y : Type) [TopologicalSpace Y],
        Nonempty Y → CompactSpace Y → T2Space Y → ZeroDimensionalSpace Y → topWeight Y ≤ κ →
        IsHomogeneousSpace (B × Y)

/-- Universal absorbing zero-dimensional homogeneous compactum `B(τ)`
[qagt-v28n2-p167-arhangel-skii, Problem 2, p. 1; Type A (ZFC)]. For every uncountable cardinal
`τ`, does there exist a nonempty zero-dimensional homogeneous compact Hausdorff space `B` such
that `B × Y ≃ₜ B` for every nonempty zero-dimensional compact Hausdorff `Y` of weight `≤ τ`? -/
def ArhangelskiiUniversalAbsorbingZeroDimCompactum : Prop :=
  ∀ κ : Cardinal.{0}, ℵ₀ < κ →
    ∃ (B : Type) (_ : TopologicalSpace B),
      Nonempty B ∧ CompactSpace B ∧ T2Space B ∧ ZeroDimensionalSpace B ∧ IsHomogeneousSpace B ∧
      ∀ (Y : Type) [TopologicalSpace Y],
        Nonempty Y → CompactSpace Y → T2Space Y → ZeroDimensionalSpace Y → topWeight Y ≤ κ →
        Nonempty ((B × Y) ≃ₜ B)

/-- Homogeneity of `A(τ) × Y` for uncountable Alexandroff one-point compactifications
[qagt-v28n2-p167-arhangel-skii, Problem 3, p. 2; Type A (ZFC)]. For every uncountable discrete
space `D`, does there exist a nonempty compact Hausdorff space `Y` such that `OnePoint D × Y`
is homogeneous? -/
def ArhangelskiiAlexandroffCompactificationHomogeneousProduct : Prop :=
  ∀ (D : Type) [TopologicalSpace D], DiscreteTopology D → ¬ Countable D →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (OnePoint D × Y)

/-- Extremally disconnected compact factor of a homogeneous compact product
[qagt-v28n2-p167-arhangel-skii, Problem 4, p. 2; Type A (ZFC)]. Do there exist an infinite
extremally disconnected compact Hausdorff space `X` and a nonempty compact Hausdorff space `Y`
such that `X × Y` is homogeneous? -/
def ArhangelskiiExtremallyDisconnectedCompactHomogeneousProduct : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    Infinite X ∧ CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X ∧
    Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (X × Y)

/-- Compact factor making `βℕ × Y` homogeneous
[qagt-v28n2-p167-arhangel-skii, Problem 5, p. 3; Type A (ZFC)]. Does there exist a nonempty
compact Hausdorff space `Y` such that `βℕ × Y` is homogeneous? -/
def ArhangelskiiBetaNatHomogeneousProduct : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (StoneCech ℕ × Y)

/-- Compact factor making `ℕ* × Y` homogeneous
[qagt-v28n2-p167-arhangel-skii, Problem 6, p. 3; Type A (ZFC)]. Does there exist a nonempty
compact Hausdorff space `Y` such that `(βℕ \ ℕ) × Y` is homogeneous? -/
def ArhangelskiiBetaNatRemainderHomogeneousProduct : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (BetaNatRemainder × Y)

/-- Compact factor making `Y × Z` homogeneous for every Peano continuum `Y`
[qagt-v28n2-p167-arhangel-skii, Problem 7, p. 3; Type A (ZFC)]. For every connected, locally
connected metrizable compactum `Y`, does there exist a nonempty compact Hausdorff space `Z`
such that `Y × Z` is homogeneous? -/
def ArhangelskiiPeanoContinuumHomogeneousProduct : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    IsPeanoContinuum Y →
    ∃ (Z : Type) (_ : TopologicalSpace Z),
      Nonempty Z ∧ CompactSpace Z ∧ T2Space Z ∧ IsHomogeneousSpace (Y × Z)

/-- Homogeneity of the product `F_τ` of all nonempty closed subsets of `2^τ`
[qagt-v28n2-p167-arhangel-skii, Problem 8, p. 3; Type A (ZFC)]. Does there exist an uncountable
set `D` such that the product `F_D` of all nonempty closed subspaces of `D → Bool` is
homogeneous? -/
def ArhangelskiiProductClosedSubsetsCantorCubeHomogeneous : Prop :=
  ∃ D : Type, ¬ Countable D ∧
    let P := {K : Set (D → Bool) // IsClosed K ∧ K.Nonempty}
    IsHomogeneousSpace ((K : P) → ↥K.val)

/-- Homogeneity of the power `F_τ^{2^τ}` of the product of closed subsets of `2^τ`
[qagt-v28n2-p167-arhangel-skii, Problem 9, p. 3; Type A (ZFC)]. Does there exist an uncountable
set `D` such that `(F_D)^{2^{|D|}}` is homogeneous? -/
def ArhangelskiiPowerProductClosedSubsetsCantorCubeHomogeneous : Prop :=
  ∃ D : Type, ¬ Countable D ∧
    let P := {K : Set (D → Bool) // IsClosed K ∧ K.Nonempty}
    IsHomogeneousSpace (P → (K : P) → ↥K.val)

/-- Compact factor making `(ω₁ + 1) × Y` homogeneous
[qagt-v28n2-p167-arhangel-skii, Problem 14, p. 5; Type A (ZFC)]. Does there exist a nonempty
compact Hausdorff space `Y` such that `(ω₁ + 1) × Y` is homogeneous? -/
def ArhangelskiiOmegaOnePlusOneHomogeneousProduct : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧
    IsHomogeneousSpace (Set.Iic (Ordinal.omega 1 : Ordinal.{0}) × Y)

/-- Zero-dimensional compact factor making `Y × Z` homogeneous for every zero-dimensional
compactum `Y` [qagt-v28n2-p167-arhangel-skii, Problem 15, p. 5; Type A (ZFC)]. For every
nonempty zero-dimensional compact Hausdorff space `Y`, does there exist a nonempty
zero-dimensional compact Hausdorff space `Z` such that `Y × Z` is homogeneous? -/
def ArhangelskiiEveryZeroDimCompactHasHomogeneousProduct : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    Nonempty Y → CompactSpace Y → T2Space Y → ZeroDimensionalSpace Y →
    ∃ (Z : Type) (_ : TopologicalSpace Z),
      Nonempty Z ∧ CompactSpace Z ∧ T2Space Z ∧ ZeroDimensionalSpace Z ∧
      IsHomogeneousSpace (Y × Z)

/-! ### Section 11: Georgiou & Megaritis, Relative Dimensions (`qagt-v29n1-p1`, `p17`) -/

/-- Valuyeva's minimum-superspace formula for relative dimension `dim(Q, X)`
[qagt-v29n1-p1-georgiou, Remark p. 4 (Valuyeva Question 1); Type A (ZFC)]. For every regular `T₁`
space `X` and subspace `Q ⊆ X`, does `dim(Q, X) ≤ n` imply there is an intermediate subspace
`Q ⊆ Y ⊆ X` with `dim Y ≤ n`? -/
def GeorgiouMegaritisRelDimEqualsMinIntermediateDim : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Q : Set X) (n : ℕ),
    RegularSpace X → T1Space X → RelDimLe n Q →
    ∃ Y : Set X, Q ⊆ Y ∧ CoveringDimLe n ↥Y

/-- Universal pair for relative covering dimension `dim(Q, X) ≤ n` of bounded weight
[qagt-v29n1-p17-georgiou, Question 1, p. 12; Type A (ZFC)]. For every `n : ℕ` and infinite
cardinal `κ`, does the class of pairs `(Q, X)` of Tychonoff spaces of weight `≤ κ` with
`dim(Q, X) ≤ n` contain a universal pair `(Q_T, T)`? -/
def GeorgiouMegaritisUniversalPairForRelDim : Prop :=
  ∀ (n : ℕ) (κ : Cardinal.{0}), ℵ₀ ≤ κ →
    ∃ (T : Type) (_ : TopologicalSpace T) (QT : Set T),
      T35Space T ∧ topWeight T ≤ κ ∧ RelDimLe n QT ∧
      ∀ (X : Type) [TopologicalSpace X] (QX : Set X),
        T35Space X → topWeight X ≤ κ → RelDimLe n QX →
        ∃ e : X → T, IsEmbedding e ∧ e '' QX ⊆ QT

/-- Universal pair for relative covering dimension `dim*(Q, X) ≤ n` of bounded weight
[qagt-v29n1-p17-georgiou, Question 2, p. 12; Type A (ZFC)]. For every `n : ℕ` and infinite
cardinal `κ`, does the class of pairs `(Q, X)` of Tychonoff spaces of weight `≤ κ` with
`dim*(Q, X) ≤ n` contain a universal pair `(Q_T, T)`? -/
def GeorgiouMegaritisUniversalPairForRelDimStar : Prop :=
  ∀ (n : ℕ) (κ : Cardinal.{0}), ℵ₀ ≤ κ →
    ∃ (T : Type) (_ : TopologicalSpace T) (QT : Set T),
      T35Space T ∧ topWeight T ≤ κ ∧ RelDimStarLe n QT ∧
      ∀ (X : Type) [TopologicalSpace X] (QX : Set X),
        T35Space X → topWeight X ≤ κ → RelDimStarLe n QX →
        ∃ e : X → T, IsEmbedding e ∧ e '' QX ⊆ QT

/-- Product theorem for `dim*` in metrizable spaces
[qagt-v29n1-p17-georgiou, Question 3, p. 13; Type A (ZFC)]. For all metrizable spaces `X, Y` and
subsets `Q_X ⊆ X`, `Q_Y ⊆ Y`, does `dim*(Q_X × Q_Y, X × Y) ≤ dim*(Q_X, X) + dim*(Q_Y, Y)` hold? -/
def GeorgiouMegaritisProductTheoremRelDimStarMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (QX : Set X) (QY : Set Y) (n m : ℕ),
    MetrizableSpace X → MetrizableSpace Y →
    RelDimStarLe n QX → RelDimStarLe m QY → RelDimStarLe (n + m) (QX ×ˢ QY)

/-! ### Section 12: Tall, Set-Theoretic Problems on Lindelöf Spaces (`qagt-v29n2-p91-tall`) -/

/-- Every productively Lindelöf space is powerfully Lindelöf
[qagt-v29n2-p91-tall, Problem 1.2, p. 2; Type A (ZFC)]. Is the countable power `ℕ → X` of every
productively Lindelöf regular `T₁` space `X` Lindelöf? -/
def TallProductivelyLindelofIsPowerfullyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsProductivelyLindelof X → LindelofSpace (ℕ → X)

/-- Every productively Lindelöf space is Alster
[qagt-v29n2-p91-tall, Problem 1.5, p. 2; Type A (ZFC)]. Is every productively Lindelöf regular
`T₁` space an Alster space? -/
def TallProductivelyLindelofIsAlster : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsProductivelyLindelof X → IsAlsterSpace X

/-- Every productively Lindelöf space is a D-space
[qagt-v29n2-p91-tall, Problem 2.6, p. 3; Type A (ZFC)]. Is every productively Lindelöf regular
`T₁` space a D-space? -/
def TallProductivelyLindelofIsDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsProductivelyLindelof X → IsDSpace X

/-- Every productively Lindelöf metrizable space is `σ`-compact
[qagt-v29n2-p91-tall, Problem 3.4, p. 5; Type A (ZFC)]. Is every productively Lindelöf
metrizable space `σ`-compact? -/
def TallProductivelyLindelofMetrizableIsSigmaCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    MetrizableSpace X → IsProductivelyLindelof X → SigmaCompactSpace X

/-- Co-analytic productively Lindelöf metrizable spaces assuming a Michael space
[qagt-v29n2-p91-tall, Problem 3.10, p. 5; Type B (Conditional)]. Assuming a Michael space exists,
must every co-analytic productively Lindelöf metrizable space be `σ`-compact? -/
def TallMichaelImpliesCoAnalyticProductivelyLindelofSigmaCompact : Prop :=
  ExistsMichaelSpace → ∀ (X : Type) [TopologicalSpace X],
    IsCoAnalyticMetrizable X → IsProductivelyLindelof X → SigmaCompactSpace X

/-- Does `𝔡 = ℵ₁` imply productively Lindelöf metrizable spaces are `σ`-compact
[qagt-v29n2-p91-tall, Problem 3.13 (part 1), p. 6; Type C (Consistency)]. Does `𝔡 = ℵ₁` imply
that every productively Lindelöf metrizable space is `σ`-compact? The source asks this under 𝔡 = ℵ₁;
the statement here drops that hypothesis, so a proof from it shows the statement consistent. -/
def TallDominatingAlephOneImpliesProductivelyLindelofSigmaCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    MetrizableSpace X → IsProductivelyLindelof X → SigmaCompactSpace X

/-- Does `𝔡 = ℵ₁` imply productively Lindelöf metrizable spaces are `σ`-compact
[qagt-v29n2-p91-tall, Problem 3.13 (part 1), p. 6; Type B (Conditional)]. Does `𝔡 = ℵ₁` imply that
every productively Lindelöf metrizable space is `σ`-compact? This is the question as the source
poses it, under 𝔡 = ℵ₁; TBE-OP-1715 states the conclusion alone. It is a model question: a model of
𝔡 = ℵ₁ in which the conclusion fails answers it. -/
def TallDominatingAlephOneImpliesProductivelyLindelofSigmaCompactConditional : Prop :=
  dominatingNumber = (Cardinal.aleph 1 : Cardinal.{0}) →
    TallDominatingAlephOneImpliesProductivelyLindelofSigmaCompact

/-- Does a Michael space imply productively Lindelöf metrizable spaces are Hurewicz
[qagt-v29n2-p91-tall, Problem 3.13 (part 2), p. 6; Type B (Conditional)]. Does the existence of
a Michael space imply that every productively Lindelöf metrizable space is Hurewicz? -/
def TallMichaelImpliesProductivelyLindelofHurewicz : Prop :=
  ExistsMichaelSpace → ∀ (X : Type) [TopologicalSpace X],
    MetrizableSpace X → IsProductivelyLindelof X → IsHurewiczSpace X

/-- Under CH, every Lindelöf `T₂` space with `G_δ` points is indestructible
[qagt-v29n2-p91-tall, Problem 4.6, p. 6 (with Theorem 5.5, p. 8); Type C (Consistency)]. Does
CH imply that for every Lindelöf Hausdorff space `X` with `G_δ` points, Player ONE has no winning
strategy in `G_1^{ω₁}(𝒪, 𝒪)` (equivalently, `X` is countably-closed-forcing indestructible)? The
source asks this under CH; the statement here drops that hypothesis, so a proof from it shows the
statement consistent. -/
def TallChImpliesLindelofGDeltaPointsIndestructible : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → LindelofSpace X → (∀ x : X, IsGδ ({x} : Set X)) → ¬ OneWinsG1OmegaOne X

/-- Cardinality bound `≤ 2^{ℵ₀}` for Menger Hausdorff spaces with `G_δ` points
[qagt-v29n2-p91-tall, Problem 4.10, p. 7; Type C (Consistency)]. Is it consistent with ZFC that
every Menger Hausdorff space with `G_δ` points has cardinality at most `𝔠`? -/
def TallMengerHausdorffGDeltaPointsCardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → IsMengerSpace X → (∀ x : X, IsGδ ({x} : Set X)) → #X ≤ 𝔠

/-- Game equivalence for `S_1^{ω₁}(𝒪, 𝒪)` on Lindelöf spaces
[qagt-v29n2-p91-tall, Problem 5.4 (`S_1`), p. 8; Type A (ZFC)]. If a regular `T₁` Lindelöf space
satisfies `S_1^{ω₁}(𝒪, 𝒪)`, must Player ONE fail to have a winning strategy in
`G_1^{ω₁}(𝒪, 𝒪)`? -/
def TallS1OmegaOneImpliesNoOneWinG1OmegaOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → LindelofSpace X →
    SatisfiesS1OmegaOne X → ¬ OneWinsG1OmegaOne X

/-- Game equivalence for `S_{fin}^{ω₁}(𝒪, 𝒪)` on Lindelöf spaces
[qagt-v29n2-p91-tall, Problem 5.4 (`S_{fin}`), p. 8; Type A (ZFC)]. If a regular `T₁` Lindelöf
space satisfies `S_{fin}^{ω₁}(𝒪, 𝒪)`, must Player ONE fail to have a winning strategy in
`G_{fin}^{ω₁}(𝒪, 𝒪)`? -/
def TallSfinOmegaOneImpliesNoOneWinGfinOmegaOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → LindelofSpace X →
    SatisfiesSfinOmegaOne X → ¬ OneWinsGfinOmegaOne X

/-- Reflection of Lindelöf P-spaces of size `ℵ₂` under GCH
[qagt-v29n2-p91-tall, Problem 6.4, p. 9; Type C (Consistency)]. Is it consistent with ZFC + GCH
that every regular `T₁` Lindelöf P-space of cardinality `ℵ₂` has a Lindelöf subspace of
cardinality `ℵ₁`? -/
def TallGchLindelofPSpaceAlephTwoHasLindelofAlephOne : Prop :=
  (∀ α : Ordinal.{0}, (2 : Cardinal.{0}) ^ Cardinal.aleph α = Cardinal.aleph (α + 1)) ∧
    ∀ (X : Type) [TopologicalSpace X],
      RegularSpace X → T1Space X → LindelofSpace X → IsPSpace X →
      #X = (Cardinal.aleph 2 : Cardinal.{0}) →
      ∃ Y : Set X, #Y = (Cardinal.aleph 1 : Cardinal.{0}) ∧ LindelofSpace ↥Y

/-- Subspace of size `ℵ₁` with a weaker Lindelöf topology inside a Lindelöf space of size `ℵ₂`
[qagt-v29n2-p91-tall, Problem 6.7, p. 10; Type A (ZFC)]. Does every regular `T₁` Lindelöf space
of cardinality `ℵ₂` have a subspace `Y` of cardinality `ℵ₁` admitting a coarser regular `T₁`
Lindelöf topology? -/
def TallLindelofAlephTwoHasWeakerLindelofSubspaceAlephOne : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X],
    RegularSpace X → T1Space X → LindelofSpace X →
    #X = (Cardinal.aleph 2 : Cardinal.{0}) →
    ∃ (Y : Set X) (t' : TopologicalSpace ↥Y),
      #Y = (Cardinal.aleph 1 : Cardinal.{0}) ∧
      (@instTopologicalSpaceSubtype X _ t) ≤ t' ∧
      @RegularSpace ↥Y t' ∧ @T1Space ↥Y t' ∧ @LindelofSpace ↥Y t'

/-- Lindelöf subspace of size `ℵ₁` in every uncountable countably tight compactum in ZFC
[qagt-v29n2-p91-tall, Problem 6.11, p. 10; Type A (ZFC)]. Does every uncountable countably tight
compact Hausdorff space contain a Lindelöf subspace of cardinality `ℵ₁`? -/
def TallCountablyTightCompactHasLindelofSubspaceAlephOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → CountablyTightSpace X → ¬ Countable X →
    ∃ Y : Set X, #Y = (Cardinal.aleph 1 : Cardinal.{0}) ∧ LindelofSpace ↥Y

/-- ZFC Lindelöf space whose `G_δ`-modification has Lindelöf degree `> 2^{ℵ₀}`
[qagt-v29n2-p91-tall, Problem 8.1, p. 11; Type A (ZFC)]. Does there exist in ZFC a regular `T₁`
Lindelöf space whose `G_δ`-modification topology has Lindelöf degree strictly greater than `𝔠`? -/
def TallLindelofGDeltaModificationDegreeGtCZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ LindelofSpace X ∧
    𝔠 < @topLindelofDegree X (gDeltaTopology X)

/-! ### Section 13: Illanes, Uniqueness of Hyperspaces (`qagt-v30n1-p21-illanes`) -/

/-- Smooth fans with infinitely many endpoints lack unique hyperspace `C_n(X)`
[qagt-v30n1-p21-illanes, Problem 5, p. 11; Type A (ZFC)]. Does every smooth fan `X` with
infinitely many endpoints fail to have unique hyperspace `C_n(X)` for every `n ≥ 2`? -/
def IllanesSmoothFanInfiniteEndpointsNoUniqueCn : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    2 ≤ n → IsSmoothFan X → {e : X | IsEndpoint e}.Infinite → ¬ HasUniqueNFoldHyperspace n X

/-- Compactifications of the ray `[0, ∞)` have unique hyperspace `C_n(X)` for `n ≥ 2`
[qagt-v30n1-p21-illanes, Question 15, p. 15; Type A (ZFC)]. Does every compactification `X` of
the ray `[0, ∞)` have unique hyperspace `C_n(X)` for every `n ≥ 2`? -/
def IllanesRayCompactificationUniqueCn : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    2 ≤ n → IsRayCompactification X → HasUniqueNFoldHyperspace n X

/-- Compactifications of `ℝ` with disconnected remainder have unique hyperspace `C_2(X)`
[qagt-v30n1-p21-illanes, Question 17, p. 15; Type A (ZFC)]. Does every compactification `X` of
the real line `ℝ` (not an arc) whose remainder is disconnected have unique hyperspace `C_2(X)`? -/
def IllanesRealLineCompactificationDisconnectedRemUniqueC2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (e : ℝ → X),
    IsMetricContinuum X → IsEmbedding e → Dense (range e) →
    ¬ Nonempty (X ≃ₜ unitInterval) → ¬ IsConnected (range e)ᶜ →
    HasUniqueNFoldHyperspace 2 X

/-- Compactifications of the real line `ℝ` have unique hyperspace `C_2(X)`
[qagt-v30n1-p21-illanes, Question 18, p. 15; Type A (ZFC)]. Does every compactification `X` of
the real line `ℝ` have unique hyperspace `C_2(X)`? -/
def IllanesRealLineCompactificationUniqueC2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsRealLineCompactification X → HasUniqueNFoldHyperspace 2 X

/-- Indecomposable arc continua have unique Vietoris hyperspace `2^X`
[qagt-v30n1-p21-illanes, Problem 23 (`2^X`), p. 17; Type A (ZFC)]. Does every indecomposable arc
continuum `X` have unique hyperspace `2^X`? -/
def IllanesIndecomposableArcContinuumUniqueVietoris : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsIndecomposableArcContinuum X → HasUniqueVietoris X

/-- Indecomposable arc continua have unique 2-fold hyperspace `C_2(X)`
[qagt-v30n1-p21-illanes, Problem 23 (`C_2`), p. 17; Type A (ZFC)]. Does every indecomposable arc
continuum `X` have unique hyperspace `C_2(X)`? -/
def IllanesIndecomposableArcContinuumUniqueC2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsIndecomposableArcContinuum X → HasUniqueNFoldHyperspace 2 X

/-- Uncountable family of pairwise non-homeomorphic chainable continua with homeomorphic `C(X)`
[qagt-v30n1-p21-illanes, Question 25, p. 18; Type A (ZFC)]. Do there exist a chainable continuum
`X` and an uncountable family `{Z_α : α ∈ J}` of pairwise non-homeomorphic chainable continua
such that `C(X) ≃ₜ C(Z_α)` for every `α ∈ J`? -/
def IllanesUncountableChainableContinuaSameSubcontinuumHyperspace : Prop :=
  ∃ (X : Type) (_ : PseudoMetricSpace X) (J : Type) (Z : J → Type)
    (_ : ∀ α, PseudoMetricSpace (Z α)),
    IsChainableContinuum X ∧ ¬ Countable J ∧
    (∀ α, IsChainableContinuum (Z α) ∧
      Nonempty (SubcontinuumHyperspace X ≃ₜ SubcontinuumHyperspace (Z α))) ∧
    ∀ α β : J, α ≠ β → ¬ Nonempty (Z α ≃ₜ Z β)

/-- Pair of non-homeomorphic chainable continua with homeomorphic `C_2`
[qagt-v30n1-p21-illanes, Question 26, p. 18; Type A (ZFC)]. Do there exist two non-homeomorphic
chainable continua `X` and `Y` such that `C_2(X) ≃ₜ C_2(Y)`? -/
def IllanesNonHomeomorphicChainableSameC2 : Prop :=
  ∃ (X Y : Type) (_ : PseudoMetricSpace X) (_ : PseudoMetricSpace Y),
    IsChainableContinuum X ∧ IsChainableContinuum Y ∧
    ¬ Nonempty (X ≃ₜ Y) ∧ Nonempty (NFoldHyperspace X 2 ≃ₜ NFoldHyperspace Y 2)

/-- `C`-determinacy of the class of circle-like continua
[qagt-v30n1-p21-illanes, Question 27, p. 18; Type A (ZFC)]. If `X` and `Y` are circle-like
metric continua with `C(X) ≃ₜ C(Y)`, must `X` and `Y` be homeomorphic? -/
def IllanesCircleLikeContinuaAreCDetermined : Prop :=
  ∀ (X Y : Type) [PseudoMetricSpace X] [PseudoMetricSpace Y],
    IsCircleLikeContinuum X → IsCircleLikeContinuum Y →
    Nonempty (SubcontinuumHyperspace X ≃ₜ SubcontinuumHyperspace Y) → Nonempty (X ≃ₜ Y)

/-- Pair of non-homeomorphic fans with homeomorphic `C_2`
[qagt-v30n1-p21-illanes, Question 31, p. 19; Type A (ZFC)]. Do there exist two non-homeomorphic
fans `X` and `Y` such that `C_2(X) ≃ₜ C_2(Y)`? -/
def IllanesNonHomeomorphicFansSameC2 : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    IsFan X ∧ IsFan Y ∧ ¬ Nonempty (X ≃ₜ Y) ∧
    Nonempty (NFoldHyperspace X 2 ≃ₜ NFoldHyperspace Y 2)

/-- `C_n`-determinacy of smooth fans for `n ≥ 2`
[qagt-v30n1-p21-illanes, Question 32, p. 19; Type A (ZFC)]. For `n ≥ 2`, if `X` and `Y` are
smooth fans with `C_n(X) ≃ₜ C_n(Y)`, must `X` and `Y` be homeomorphic? -/
def IllanesSmoothFansAreCnDetermined : Prop :=
  ∀ (n : ℕ) (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    2 ≤ n → IsSmoothFan X → IsSmoothFan Y →
    Nonempty (NFoldHyperspace X n ≃ₜ NFoldHyperspace Y n) → Nonempty (X ≃ₜ Y)

/-- `2^X`-determinacy of smooth fans with infinitely many endpoints
[qagt-v30n1-p21-illanes, Question 33, p. 20; Type A (ZFC)]. If `X` and `Y` are smooth fans such
that `2^X ≃ₜ 2^Y` and `X` has infinitely many endpoints, must `X` and `Y` be homeomorphic? -/
def IllanesSmoothFansInfiniteEndpointsVietorisDetermined : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsSmoothFan X → IsSmoothFan Y → {e : X | IsEndpoint e}.Infinite →
    Nonempty (VietorisHyperspace X ≃ₜ VietorisHyperspace Y) → Nonempty (X ≃ₜ Y)

/-- Uniqueness of symmetric products `F_n(X)` for all dendrites
[qagt-v30n1-p21-illanes, Problem 36, p. 21; Type A (ZFC)]. Does every dendrite `X` have unique
symmetric product `F_n(X)` for every `n ≥ 2`? -/
def IllanesAllDendritesUniqueSymmetricProduct : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    2 ≤ n → IsDendrite X → HasUniqueSymmetricProduct n X

/-- Uniqueness of symmetric products `F_n(X)` for chainable continua
[qagt-v30n1-p21-illanes, Question 40 (chainable), p. 22; Type A (ZFC)]. Does every chainable
metric continuum `X` have unique symmetric product `F_n(X)` for every `n ≥ 2`? -/
def IllanesChainableContinuaUniqueSymmetricProduct : Prop :=
  ∀ (X : Type) [PseudoMetricSpace X] (n : ℕ),
    2 ≤ n → IsChainableContinuum X → HasUniqueSymmetricProduct n X

/-- Uniqueness of symmetric products `F_n(X)` for circle-like continua
[qagt-v30n1-p21-illanes, Question 40 (circle-like), p. 22; Type A (ZFC)]. Does every circle-like
metric continuum `X` have unique symmetric product `F_n(X)` for every `n ≥ 2`? -/
def IllanesCircleLikeContinuaUniqueSymmetricProduct : Prop :=
  ∀ (X : Type) [PseudoMetricSpace X] (n : ℕ),
    2 ≤ n → IsCircleLikeContinuum X → HasUniqueSymmetricProduct n X

/-- Uniqueness of `F_2(X)` and `F_3(X)` for all fans
[qagt-v30n1-p21-illanes, Question 41 (`n ∈ {2, 3}`), p. 22; Type A (ZFC)]. Does every fan `X`
have unique symmetric products `F_2(X)` and `F_3(X)`? (The cases `n ≥ 4` were solved
affirmatively in proofs by Hernández-Gutiérrez and Martínez-de-la-Vega.) -/
def IllanesAllFansUniqueF2AndF3 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsFan X → HasUniqueSymmetricProduct 2 X ∧ HasUniqueSymmetricProduct 3 X

/-- Uniqueness of `F_2(X)` and `F_3(X)` for indecomposable arc continua
[qagt-v30n1-p21-illanes, Question 42, p. 22; Type A (ZFC)]. Does every indecomposable arc
continuum `X` have unique symmetric products `F_2(X)` and `F_3(X)`? -/
def IllanesIndecomposableArcContinuaUniqueF2AndF3 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsIndecomposableArcContinuum X →
    HasUniqueSymmetricProduct 2 X ∧ HasUniqueSymmetricProduct 3 X

/-- Finite-dimensional continuum without unique symmetric product `F_n(X)`
[qagt-v30n1-p21-illanes, Question 43, p. 22; Type A (ZFC)]. Does there exist a finite-dimensional
metric continuum `X` and an integer `n ≥ 2` such that `X` fails to have unique symmetric product
`F_n(X)`? -/
def IllanesFiniteDimContinuumWithoutUniqueSymmetricProduct : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (d n : ℕ),
    IsMetricContinuum X ∧ CoveringDimLe d X ∧ 2 ≤ n ∧ ¬ HasUniqueSymmetricProduct n X

/-- Uniqueness of the second symmetric product `F_2(P)` of the pseudo-arc
[qagt-v30n1-p21-illanes, Question 45, p. 22; Type A (ZFC)]. Does the pseudo-arc `P` have unique
second symmetric product `F_2(P)`? -/
def IllanesPseudoArcUniqueSecondSymmetricProduct : Prop :=
  ∀ (X : Type) [PseudoMetricSpace X], IsPseudoArc X → HasUniqueSymmetricProduct 2 X

/-! ### Section 14: Juhász & van Mill, Connected Ultrafilters (`qagt-v30n2-p103-juhasz`) -/

/-- Connectedly generated free ultrafilter on a Hausdorff space
[qagt-v30n2-p103-juhasz, Question 3 (`T₂`), p. 2; Type A (ZFC)]. Does there exist a Hausdorff
space `X` admitting a free ultrafilter generated by connected subsets? -/
def JuhaszVanMillConnectedlyGeneratedFreeUltrafilterT2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (U : Ultrafilter X),
    T2Space X ∧ IsConnectedlyGeneratedFreeUltrafilter U

/-- Connectedly generated free ultrafilter on a regular Hausdorff space
[qagt-v30n2-p103-juhasz, Question 3 (`T₃`), p. 2; Type A (ZFC)]. Does there exist a regular `T₁`
space `X` admitting a free ultrafilter generated by connected subsets? -/
def JuhaszVanMillConnectedlyGeneratedFreeUltrafilterT3 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (U : Ultrafilter X),
    RegularSpace X ∧ T1Space X ∧ IsConnectedlyGeneratedFreeUltrafilter U

/-- Connectedly generated free ultrafilter on a countable Hausdorff space
[qagt-v30n2-p103-juhasz, Question 3 (countable `T₂`), p. 2; Type A (ZFC)]. Does there exist a
countable Hausdorff space `X` admitting a free ultrafilter generated by connected subsets? -/
def JuhaszVanMillConnectedlyGeneratedFreeUltrafilterCountableT2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (U : Ultrafilter X),
    Countable X ∧ T2Space X ∧ IsConnectedlyGeneratedFreeUltrafilter U

/-! ### Section 15: Todorov & Valov, Generalized Cantor Manifolds (`qagt-v30n2-p93-todorov`) -/

/-- Homogeneous `n`-dimensional metric continua as `V^n`-continua
[qagt-v30n2-p93-todorov, Question 2.4 (`dim`), p. 4; Type A (ZFC)]. Is every `n`-dimensional
(`n ≥ 2`) homogeneous metric continuum a `V^n`-continuum (Alexandroff `D^{n-2}`-manifold)? -/
def TodorovValovHomogeneousMetricContinuumIsVnContinuum : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X],
    2 ≤ n → IsMetricContinuum X → IsHomogeneousSpace X →
    CoveringDimLe n X → ¬ CoveringDimLe (n - 1) X → IsVnContinuum n X

/-- Strongly infinite-dimensional homogeneous metric continua as Alexandroff `WID`-manifolds
[qagt-v30n2-p93-todorov, Question 2.4 (`WID`), p. 4; Type A (ZFC)]. Is every strongly
infinite-dimensional homogeneous metric continuum an Alexandroff `WID`-manifold? -/
def TodorovValovHomogeneousMetricContinuumIsAlexandroffWidManifold : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsHomogeneousSpace X → ¬ IsWeaklyInfiniteDimensional X →
    IsAlexandroffManifoldFor (fun Y tY => @IsWeaklyInfiniteDimensional Y tY) X

/-- Non-`C` homogeneous metric continua as Alexandroff `C`-manifolds
[qagt-v30n2-p93-todorov, Question 2.4 (`C`), p. 4; Type A (ZFC)]. Is every homogeneous metric
continuum that is not a `C`-space an Alexandroff `C`-manifold? -/
def TodorovValovHomogeneousMetricContinuumIsAlexandroffCManifold : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsHomogeneousSpace X → ¬ IsCSpace X →
    IsAlexandroffManifoldFor (fun Y tY => @IsCSpace Y tY) X

/-- Alexandroff `WID`-manifold that is not a Mazurkiewicz `WID`-manifold
[qagt-v30n2-p93-todorov, Question 2.6 (`WID`), p. 5; Type A (ZFC)]. Does there exist a compact
metrizable Alexandroff `WID`-manifold that fails to be a Mazurkiewicz `WID`-manifold? -/
def TodorovValovAlexandroffWidManifoldNotMazurkiewicz : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ MetrizableSpace X ∧
    IsAlexandroffManifoldFor (fun Y tY => @IsWeaklyInfiniteDimensional Y tY) X ∧
    ¬ IsMazurkiewiczManifoldFor (fun Y tY => @IsWeaklyInfiniteDimensional Y tY) X

/-- Alexandroff `C`-manifold that is not a Mazurkiewicz `C`-manifold
[qagt-v30n2-p93-todorov, Question 2.6 (`C`), p. 5; Type A (ZFC)]. Does there exist a compact
metrizable Alexandroff `C`-manifold that fails to be a Mazurkiewicz `C`-manifold? -/
def TodorovValovAlexandroffCManifoldNotMazurkiewicz : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ MetrizableSpace X ∧
    IsAlexandroffManifoldFor (fun Y tY => @IsCSpace Y tY) X ∧
    ¬ IsMazurkiewiczManifoldFor (fun Y tY => @IsCSpace Y tY) X

/-- Homogeneous `n`-dimensional metric continua as Mazurkiewicz `D^{n-2}`-manifolds
[qagt-v30n2-p93-todorov, Question 2.7 (`dim`), p. 5; Type A (ZFC)]. Is every `n`-dimensional
(`n ≥ 2`) homogeneous metric continuum a Mazurkiewicz manifold with respect to spaces of
covering dimension at most `n - 2`? -/
def TodorovValovHomogeneousMetricContinuumIsMazurkiewiczDimManifold : Prop :=
  ∀ (n : ℕ) (X : Type) [TopologicalSpace X],
    2 ≤ n → IsMetricContinuum X → IsHomogeneousSpace X →
    CoveringDimLe n X → ¬ CoveringDimLe (n - 1) X →
    IsMazurkiewiczManifoldFor (fun Y tY => @CoveringDimLe (n - 2) Y tY) X

/-- Strongly infinite-dimensional homogeneous metric continua as Mazurkiewicz `WID`-manifolds
[qagt-v30n2-p93-todorov, Question 2.7 (`WID`), p. 5; Type A (ZFC)]. Is every strongly
infinite-dimensional homogeneous metric continuum a Mazurkiewicz `WID`-manifold? -/
def TodorovValovHomogeneousMetricContinuumIsMazurkiewiczWidManifold : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsHomogeneousSpace X → ¬ IsWeaklyInfiniteDimensional X →
    IsMazurkiewiczManifoldFor (fun Y tY => @IsWeaklyInfiniteDimensional Y tY) X

/-- Compact Alexandroff `C`-manifold inside every non-`C` metric compactum
[qagt-v30n2-p93-todorov, Question 2.8 (`C`), p. 5; Type A (ZFC)]. Does every compact metrizable
space that is not a `C`-space contain a compact Alexandroff `C`-manifold? -/
def TodorovValovNonCMetricCompactumContainsAlexandroffCManifold : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → ¬ IsCSpace X →
    ∃ M : Set X, IsClosed M ∧ Nontrivial ↥M ∧
      IsAlexandroffManifoldFor (fun Y tY => @IsCSpace Y tY) ↥M

/-- Compact Alexandroff `WID`-manifold inside every strongly infinite-dimensional metric compactum
[qagt-v30n2-p93-todorov, Question 2.8 (`WID`), p. 5; Type A (ZFC)]. Does every strongly
infinite-dimensional compact metrizable space contain a compact Alexandroff `WID`-manifold? -/
def TodorovValovSidMetricCompactumContainsAlexandroffWidManifold : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → ¬ IsWeaklyInfiniteDimensional X →
    ∃ M : Set X, IsClosed M ∧ Nontrivial ↥M ∧
      IsAlexandroffManifoldFor (fun Y tY => @IsWeaklyInfiniteDimensional Y tY) ↥M

/-- Joining massive sets in homogeneous continua avoiding `k`-dimensional `F_σ` subsets
[qagt-v30n2-p93-todorov, Question 2.9, p. 5; Type A (ZFC)]. In an `n`-dimensional homogeneous
locally connected metric continuum `X` with an `F_σ`-subset `M` of dimension `≤ k ≤ n - 2`, can
any two disjoint massive closed subsets `A, B` be joined in `X \ M` by a `V^{n-k-1}`-continuum? -/
def TodorovValovHomogeneousContinuumJoinMassiveSetsAvoidingFsigma : Prop :=
  ∀ (n k : ℕ) (X : Type) [TopologicalSpace X] (F : ℕ → Set X) (A B : Set X),
    2 ≤ n → k ≤ n - 2 → IsPeanoContinuum X → IsHomogeneousSpace X →
    CoveringDimLe n X → ¬ CoveringDimLe (n - 1) X →
    (∀ i, IsClosed (F i)) → CoveringDimLe k ↥(⋃ i, F i) →
    IsClosed A → IsClosed B → Disjoint A B →
    (interior A).Nonempty → (interior B).Nonempty →
    ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ Disjoint K (⋃ i, F i) ∧
      (K ∩ A).Nonempty ∧ (K ∩ B).Nonempty ∧ IsVnContinuum (n - k - 1) ↥K

/-- Non-metrizable indecomposable continua as strong Cantor `𝒦(ℵ₀)`-manifolds
[qagt-v30n2-p93-todorov, Question 3.4 (part 1), p. 7; Type A (ZFC)]. Is every (not necessarily
metrizable) indecomposable compact Hausdorff continuum a strong Cantor `𝒦(ℵ₀)`-manifold? -/
def TodorovValovIndecomposableContinuumIsStrongCantorCountableCompManifold : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsIndecomposableContinuum X →
    IsStrongCantorManifoldFor (fun Y tY => @HasAtMostCountablyManyComponents Y tY) X

/-- Non-metrizable indecomposable continua as Alexandroff `𝒦`-manifolds
[qagt-v30n2-p93-todorov, Question 3.4 (part 2), p. 7; Type A (ZFC)]. Is every (not necessarily
metrizable) indecomposable compact Hausdorff continuum an Alexandroff manifold with respect to
the class of connected compact Hausdorff spaces? -/
def TodorovValovIndecomposableContinuumIsAlexandroffContinuumManifold : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsIndecomposableContinuum X →
    IsAlexandroffManifoldFor (fun Y tY => @ConnectedSpace Y tY) X

end TopologyByExample.OpenProblems.QagtPartQ1

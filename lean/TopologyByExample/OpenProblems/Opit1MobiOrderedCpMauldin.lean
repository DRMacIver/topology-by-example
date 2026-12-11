/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Metacompactness

/-!
# Open Problems in Topology I (1990): Class MOBI, Ordered Spaces, `C_p`-Theory, and Mauldin

This module exhaustively formalizes 85 genuinely open pure-topology problems from *Open Problems in
Topology* (J. van Mill and G. M. Reed, eds., North-Holland, 1990) across Chapters 12, 13, 31, and
32 that are not already present in the existing 744-problem catalogue and remain unresolved through
2026:

* **Section 1 (Ch. 12, Bennett–Chaber)**: Generations, countable productivity, perfect-map
  invariance, point-countable base and base-of-countable-order characterizations,
  `MOBI₁ ∩ T₂ ⊆ MOBI₂`, `σ`-locally separable and separable subclasses, perfectly normal
  open-bicompact images and submetacompactness, scattered `MOBI₄` (including height 3), and
  scattered-fiber vs. isolated-point-fiber subclasses `MOBI_{i,S}` and `MOBI_{i,I}`.
* **Section 2 (Ch. 13, Bennett–Lutzer)**: Perfect LOTS without `σ`-closed-discrete dense subsets
  (Maurice–van Wouwe), non-metrizable perfect GO-spaces with point-countable bases (Heath),
  perfection of compact LOTS with hereditary `σ`-minimal bases, and dense embeddings of perfect
  GO-spaces into perfect LOTS.
* **Section 3 (Ch. 31, Arhangel'skii)**: Uniform equivalence of `C_p(X)` with `C_p(X) × ℝ` and
  `C_p(X)²`, continuous surjections onto squares in metrizable classes, collectionwise normality of
  compact `C_p(X, {0, 1})`, closed embeddings of the Sorgenfrey line and of Lindelöf, paracompact,
  normal, collectionwise normal, and countably tight spaces into topological vector spaces and
  locally convex spaces, higher-cardinal hereditary Lindelöf and spread powers of `C_p(X)`,
  `l`- and `t`-equivalence of weakly topologically equivalent metrizable spaces, `t`-equivalence
  to compacta with first-countable points, higher-cardinal tightness of compacta in `C_p(X)`,
  perfect images of co-Lindelöf spaces, compact-to-compact tightness invariance under
  `t`-equivalence, and `l`- and `u`-equivalence of `X` and `X × (ω + 1)` for compact metrizable `X`.
* **Section 4 (Ch. 32, Mauldin)**: Equivalence classes and finiteness of topologically equivalent
  Bernoulli product measures on the Cantor space, Borel and `G_δ` two-point sets in the plane,
  extendability of zero-dimensional partial two-point sets, and partitioning comeager-fiber Borel
  subsets of `[0, 1]²` into pairwise disjoint graphs of Borel isomorphisms; and, as a follow-up
  from Mauldin and Schlee's survey of Borel selections, Borel parametrizations by Borel
  isomorphisms of Borel sets whose fibres are dense `G_δ` sets.

Resolved 1990–2026 landmarks (Koszmider 2004 on `C(K) ≄ C(K) × ℝ` and `l`-equivalence with `X⁺`;
Krupski–Marciszewski 2016 on non-compact metrizable `C_p(X) ≇ C_p(X)²`; Leiderman–Levin–Pestov
1997 on linear open surjections raising `dim`; Okunev 2005 on Fréchet-Urysohn compacta under
`l`-equivalence; Pol–Baars–de Groot–Pelant 1990 on Čech-completeness; Austin 2007 on mutual
continuous images of Bernoulli measures; Kulesza 1992 on zero-dimensionality of two-point sets;
Becker 1993 on `K(I)` Borel selectors; Solecki 2002 on Borel transversals of composants of
indecomposable continua) are excluded, as are smooth dynamics and Pisot–Vijayaraghavan number
theory.

Every auxiliary helper predicate is declared as an `abbrev`, so every `def` in this module
corresponds one-to-one with a curated open problem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The dense-`G_δ` follow-up was added by
Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

universe u v

/-! ### Auxiliary Domain Predicates (`abbrev`) -/

/-- A continuous surjection `f : X → Y` is *open-bicompact* (Arhangel'skii's `MOBI` convention)
if it is an open map whose fibers are all compact Hausdorff. -/
abbrev IsOpenBicompactMap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ IsOpenMap f ∧ Surjective f ∧
    ∀ y : Y, IsCompact (f ⁻¹' {y}) ∧ T2Space ↥(f ⁻¹' {y})

/-- `T₁` separation class predicate for `MOBI₁`. -/
abbrev IsT1Class (X : Type) [TopologicalSpace X] : Prop := T1Space X

/-- `T₂` separation class predicate for `MOBI₂`. -/
abbrev IsT2Class (X : Type) [TopologicalSpace X] : Prop := T2Space X

/-- `T₃` (regular `T₁`) separation class predicate for `MOBI₃`. -/
abbrev IsT3Class (X : Type) [TopologicalSpace X] : Prop := RegularSpace X ∧ T1Space X

/-- `T₄` (normal `T₁`) separation class predicate for `MOBI₄`. -/
abbrev IsT4Class (X : Type) [TopologicalSpace X] : Prop := NormalSpace X ∧ T1Space X

/-- Unconstrained space predicate for general `MOBI` chains. -/
@[nolint unusedArguments]
abbrev AnySpaceClass (X : Type) [TopologicalSpace X] : Prop := True

/-- Separability class predicate for `MOBI_i(separable)`. -/
abbrev IsSeparableClass (X : Type) [TopologicalSpace X] : Prop := SeparableSpace X

/-- Scatteredness class predicate for `MOBI_4(scattered)`. -/
abbrev IsScatteredClass (X : Type) [TopologicalSpace X] : Prop := ScatteredSpace X

/-- A space `X` is *locally separable* if every point has an open separable neighborhood. -/
abbrev IsLocallySeparable (X : Type) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ SeparableSpace ↥U

/-- A space `X` is *`σ`-locally separable* if it is a countable union of locally separable
subspaces. -/
abbrev IsSigmaLocallySeparable (X : Type) [TopologicalSpace X] : Prop :=
  ∃ S : ℕ → Set X, (⋃ n, S n = univ) ∧ ∀ n, IsLocallySeparable ↥(S n)

/-- Unconstrained fiber predicate for general `MOBI` chains. -/
@[nolint unusedArguments]
abbrev AnyFiberClass (X : Type) [TopologicalSpace X] (_ : Set X) : Prop := True

/-- Scattered-fiber predicate for `MOBI_{i,S}`. -/
abbrev IsScatteredFiber (X : Type) [TopologicalSpace X] (S : Set X) : Prop :=
  ScatteredSpace ↥S

/-- Isolated-point-fiber predicate for `MOBI_{i,I}`: every nonempty fiber has an isolated point. -/
abbrev HasIsolatedPointFiber (X : Type) [TopologicalSpace X] (S : Set X) : Prop :=
  S.Nonempty → ∃ x : ↥S, IsOpen ({x} : Set ↥S)

/-- A space `Y` belongs to the `k`-th generation of the `MOBI` subclass determined by intermediate
separation `Sep`, initial metric-space restriction `Init`, and fiber restriction `Fiber`. -/
abbrev InMobiGen
    (Sep Init : ∀ (X : Type), TopologicalSpace X → Prop)
    (Fiber : ∀ (X : Type), TopologicalSpace X → Set X → Prop)
    (k : ℕ) (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ (X : Fin (k + 1) → Type) (t : ∀ j, TopologicalSpace (X j)),
    MetrizableSpace (X 0) ∧
    Init (X 0) (t 0) ∧
    (∀ j : Fin (k + 1), j.val ≠ 0 → Sep (X j) (t j)) ∧
    (∀ j : Fin k,
      ∃ f : X ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩ → X ⟨j.val + 1, Nat.succ_lt_succ j.isLt⟩,
        IsOpenBicompactMap f ∧
        ∀ y, Fiber (X ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩)
          (t ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩) (f ⁻¹' {y})) ∧
    Nonempty (X ⟨k, Nat.lt_succ_self k⟩ ≃ₜ Y)

/-- A space `Y` belongs to the `MOBI` subclass `(Sep, Init, Fiber)` if it lies in its `(k + 1)`-th
generation for some `k : ℕ`. -/
abbrev InMobi
    (Sep Init : ∀ (X : Type), TopologicalSpace X → Prop)
    (Fiber : ∀ (X : Type), TopologicalSpace X → Set X → Prop)
    (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ k : ℕ, InMobiGen Sep Init Fiber (k + 1) Y

/-- A basis `B` of `X` is a *base of countable order* (Arhangel'skii; Wicke–Worrell) if every
strictly decreasing sequence of members of `B` containing a point `x` forms a local base at
`x`. -/
abbrev IsBaseOfCountableOrder {X : Type u} [TopologicalSpace X] (B : Set (Set X)) : Prop :=
  IsTopologicalBasis B ∧
  ∀ (x : X) (b : ℕ → Set X),
    (∀ n, b n ∈ B ∧ x ∈ b n) →
    (∀ n, b (n + 1) ⊆ b n ∧ b (n + 1) ≠ b n) →
    ∀ U : Set X, IsOpen U → x ∈ U → ∃ n : ℕ, b n ⊆ U

/-- A space `X` has a *point-countable base of countable order*. -/
abbrev HasPointCountableBco (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsBaseOfCountableOrder B ∧ ∀ x : X, {U ∈ B | x ∈ U}.Countable

/-- A space `X` has a *closure-preserving closed cover by separable sets*. -/
abbrev HasClosurePreservingClosedSeparableCover (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type u) (F : ι → Set X),
    IsClosurePreserving F ∧
    (∀ i, IsClosed (F i) ∧ SeparableSpace ↥(F i)) ∧
    ⋃ i, F i = univ

/-- A space `X` is *developable* if it admits a sequence of open covers whose point-stars form a
neighborhood base at every point. -/
abbrev IsDevelopableSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ G : ℕ → Set (Set X),
    (∀ n, (∀ U ∈ G n, IsOpen U) ∧ ⋃₀ G n = univ) ∧
    ∀ x U, IsOpen U → x ∈ U → ∃ n, starPoint x (G n) ⊆ U

/-- A space `X` is *submetacompact* (`θ`-refinable, Worrell–Wicke) if every open cover admits a
sequence of open refinements such that every point lies in only finitely many members of at least
one refinement. -/
abbrev IsSubmetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 n = univ) ∧
      ∀ x : X, ∃ n : ℕ, {V ∈ 𝒱 n | x ∈ V}.Finite

/-- A space `X` is *weakly submetacompact* (weakly `θ`-refinable, Bennett–Lutzer) if every open
cover admits a `σ`-refinement `⋃ n, 𝒱 n` such that every point belongs to at least one and only
finitely many members of some layer `𝒱 n`. -/
abbrev IsWeaklySubmetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, ∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
      (⋃ n, ⋃₀ 𝒱 n = univ) ∧
      ∀ x : X, ∃ n : ℕ, (∃ V ∈ 𝒱 n, x ∈ V) ∧ {V ∈ 𝒱 n | x ∈ V}.Finite

/-- A topological space `X` is a *linearly ordered topological space (LOTS)* if its topology is
the open-interval order topology of some linear order on `X`. -/
abbrev IsLots (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X, @OrderTopology X t o.toPreorder

/-- A topological space `X` is *perfect* if every closed subset is a `G_δ` set. -/
abbrev IsPerfectTopSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsGδ F

/-- A space `X` has a *`σ`-closed-discrete dense subset*. -/
abbrev HasSigmaClosedDiscreteDense (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ D : ℕ → Set X, (∀ n, IsClosed (D n) ∧ IsDiscrete (D n)) ∧ Dense (⋃ n, D n)

/-- A space `X` has a *`σ`-minimal base* (Aull; Bennett–Lutzer). -/
abbrev HasSigmaMinimalBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X), IsTopologicalBasis (⋃ n, B n) ∧
    ∀ n, ∀ U ∈ B n, ¬ U ⊆ ⋃₀ (B n \ {U})

/-- Uniform continuity of a map `φ : C_p(X) → C_p(Y)` with respect to the uniformity of pointwise
convergence. -/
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

/-- A Hausdorff real *topological vector space* (linear topological space over `ℝ`). -/
abbrev IsRealTvs (E : Type u) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] : Prop :=
  T2Space E ∧
  Continuous (fun p : E × E => p.1 + p.2) ∧
  Continuous (fun x : E => -x) ∧
  Continuous (fun p : ℝ × E => p.1 • p.2)

/-- Convexity of a subset of a real vector space. -/
abbrev IsRealConvex {E : Type u} [AddCommGroup E] [Module ℝ E] (S : Set E) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x + (1 - t) • y ∈ S

/-- A Hausdorff *locally convex* real topological vector space. -/
abbrev IsLocallyConvexRealTvs (E : Type u) [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] : Prop :=
  IsRealTvs E ∧
  ∀ U : Set E, IsOpen U → (0 : E) ∈ U →
    ∃ V : Set E, IsOpen V ∧ (0 : E) ∈ V ∧ V ⊆ U ∧ IsRealConvex V

/-- Two spaces `X` and `Y` are *weakly topologically equivalent* (Arhangel'skii) if each is
homeomorphic to a closed subspace of the other. -/
abbrev AreWeaklyTopEquivalent (X : Type u) [TopologicalSpace X]
    (Y : Type v) [TopologicalSpace Y] : Prop :=
  (∃ f : X → Y, IsClosedEmbedding f) ∧ (∃ g : Y → X, IsClosedEmbedding g)

/-- A space `Y` is *co-Lindelöf* (Arhangel'skii) if it embeds topologically into `C_p(X)` for
some Lindelöf Tychonoff space `X`. -/
abbrev IsCoLindelof (Y : Type) [TopologicalSpace Y] : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (e : Y → CpSpace X),
    T35Space X ∧ LindelofSpace X ∧ IsEmbedding e

/-- The Bernoulli product weight `μ(r)` of the clopen subset of `{0, 1}^ℕ` determined by a finite
set `E` of length-`n` binary words (with `true` carrying weight `r` and `false` carrying `1 - r`).
-/
abbrev clopenBernoulliWeight (r : ℝ) (n : ℕ) (E : Finset (Fin n → Bool)) : ℝ :=
  E.sum (fun w => Finset.univ.prod (fun i : Fin n => if w i then r else 1 - r))

/-- A continuous map `f : {0, 1}^ℕ → {0, 1}^ℕ` pushes the Bernoulli product measure `μ(s)`
forward to `μ(r)` (equivalently, `μ(r)(U) = μ(s)(f⁻¹(U))` on every clopen cylinder union `U`,
which determines equality of Borel probability measures uniquely). -/
abbrev IsBernoulliPushforward (r s : ℝ) (f : (ℕ → Bool) → (ℕ → Bool)) : Prop :=
  Continuous f ∧
  ∀ (n : ℕ) (E : Finset (Fin n → Bool)),
    ∃ (m : ℕ) (F : Finset (Fin m → Bool)),
      (∀ x : ℕ → Bool,
        (fun i : Fin n => f x i.val) ∈ E ↔ (fun j : Fin m => x j.val) ∈ F) ∧
      clopenBernoulliWeight r n E = clopenBernoulliWeight s m F

/-- The Bernoulli measure `μ(r)` is a *continuous image* of `μ(s)` on `{0, 1}^ℕ`. -/
abbrev BernoulliContinuousImage (r s : ℝ) : Prop :=
  ∃ f : (ℕ → Bool) → (ℕ → Bool), IsBernoulliPushforward r s f

/-- The Bernoulli measures `μ(r)` and `μ(s)` are *topologically equivalent (homeomorphic)* on
`{0, 1}^ℕ`. -/
abbrev BernoulliHomeomorphic (r s : ℝ) : Prop :=
  ∃ h : (ℕ → Bool) ≃ₜ (ℕ → Bool), IsBernoulliPushforward r s h

/-- A subset `S` of a topological space `X` is *Borel* if it belongs to every `σ`-algebra
containing all open subsets of `X`. -/
abbrev IsBorelSet {X : Type u} [TopologicalSpace X] (S : Set X) : Prop :=
  ∀ ℬ : Set (Set X),
    (∀ U : Set X, IsOpen U → U ∈ ℬ) →
    (∀ A ∈ ℬ, Aᶜ ∈ ℬ) →
    (∀ A : ℕ → Set X, (∀ n, A n ∈ ℬ) → (⋃ n, A n) ∈ ℬ) →
    S ∈ ℬ

/-- A bijection `f : X ≃ Y` between topological spaces is a *Borel isomorphism* if preimages of
open sets under both `f` and `f.symm` are Borel. -/
abbrev IsBorelIso {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X ≃ Y) : Prop :=
  (∀ U : Set Y, IsOpen U → IsBorelSet (f ⁻¹' U)) ∧
  (∀ U : Set X, IsOpen U → IsBorelSet (f.symm ⁻¹' U))

/-- A straight line in the Euclidean plane `ℝ × ℝ`. -/
abbrev IsStraightLine (L : Set (ℝ × ℝ)) : Prop :=
  ∃ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0) ∧ L = {p : ℝ × ℝ | a * p.1 + b * p.2 = c}

/-- A *two-point set* (Mazurkiewicz set) in `ℝ × ℝ`: meets every straight line in exactly two
points. -/
abbrev IsTwoPointSet (M : Set (ℝ × ℝ)) : Prop :=
  ∀ L : Set (ℝ × ℝ), IsStraightLine L →
    ∃ p q : ℝ × ℝ, p ≠ q ∧ M ∩ L = {p, q}

/-- A *partial two-point set* in `ℝ × ℝ`: meets every straight line in at most two points. -/
abbrev IsPartialTwoPointSet (P : Set (ℝ × ℝ)) : Prop :=
  ∀ L : Set (ℝ × ℝ), IsStraightLine L →
    ∀ p q r : ℝ × ℝ, p ∈ P ∩ L → q ∈ P ∩ L → r ∈ P ∩ L → p = q ∨ p = r ∨ q = r

/-! ## Section 1: Chapter 12 — The Class MOBI (Bennett–Chaber) -/

/-- `MOBI₁` equals its second generation [van-mill-reed-1990-open-problems, Ch. 12, Problem 1(a)
(?362), p. 224; Type A (ZFC)]. Does every space in `MOBI₁` belong to the second generation of
`MOBI₁`? -/
def Mobi1EqualsSecondGeneration : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT1Class @AnySpaceClass @AnyFiberClass Y →
    InMobiGen @IsT1Class @AnySpaceClass @AnyFiberClass 2 Y

/-- `MOBI₂` equals its second generation [van-mill-reed-1990-open-problems, Ch. 12, Problem 1(a)
(?362), p. 224; Type A (ZFC)]. Does every space in `MOBI₂` belong to the second generation of
`MOBI₂`? -/
def Mobi2EqualsSecondGeneration : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT2Class @AnySpaceClass @AnyFiberClass Y →
    InMobiGen @IsT2Class @AnySpaceClass @AnyFiberClass 2 Y

/-- `MOBI₃` equals its second generation [van-mill-reed-1990-open-problems, Ch. 12, Problem 1(a)
(?362), p. 224; Type A (ZFC)]. Does every space in `MOBI₃` belong to the second generation of
`MOBI₃`? -/
def Mobi3EqualsSecondGeneration : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT3Class @AnySpaceClass @AnyFiberClass Y →
    InMobiGen @IsT3Class @AnySpaceClass @AnyFiberClass 2 Y

/-- `MOBI₄` equals its second generation [van-mill-reed-1990-open-problems, Ch. 12, Problem 1(a)
(?362), p. 224; Type C (Consistency)]. Does every space in `MOBI₄` belong to the second generation
of `MOBI₄`? -/
def Mobi4EqualsSecondGeneration : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT4Class @AnySpaceClass @AnyFiberClass Y →
    InMobiGen @IsT4Class @AnySpaceClass @AnyFiberClass 2 Y

/-- Bounded generation height for `MOBI₁` [van-mill-reed-1990-open-problems, Ch. 12, Problem 1(b)
(?362), p. 224; Type A (ZFC)]. Does there exist a finite `k` such that every space in `MOBI₁` lies
in the `k`-th generation? -/
def Mobi1BoundedGeneration : Prop :=
  ∃ k : ℕ, ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT1Class @AnySpaceClass @AnyFiberClass Y →
    InMobiGen @IsT1Class @AnySpaceClass @AnyFiberClass (k + 1) Y

/-- Bounded generation height for `MOBI₂` [van-mill-reed-1990-open-problems, Ch. 12, Problem 1(b)
(?362), p. 224; Type A (ZFC)]. Does there exist a finite `k` such that every space in `MOBI₂` lies
in the `k`-th generation? -/
def Mobi2BoundedGeneration : Prop :=
  ∃ k : ℕ, ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT2Class @AnySpaceClass @AnyFiberClass Y →
    InMobiGen @IsT2Class @AnySpaceClass @AnyFiberClass (k + 1) Y

/-- Bounded generation height for `MOBI₃` [van-mill-reed-1990-open-problems, Ch. 12, Problem 1(b)
(?362), p. 224; Type A (ZFC)]. Does there exist a finite `k` such that every space in `MOBI₃` lies
in the `k`-th generation? -/
def Mobi3BoundedGeneration : Prop :=
  ∃ k : ℕ, ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT3Class @AnySpaceClass @AnyFiberClass Y →
    InMobiGen @IsT3Class @AnySpaceClass @AnyFiberClass (k + 1) Y

/-- Bounded generation height for `MOBI₄` [van-mill-reed-1990-open-problems, Ch. 12, Problem 1(b)
(?362), p. 224; Type C (Consistency)]. Does there exist a finite `k` such that every space in
`MOBI₄` lies in the `k`-th generation? -/
def Mobi4BoundedGeneration : Prop :=
  ∃ k : ℕ, ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT4Class @AnySpaceClass @AnyFiberClass Y →
    InMobiGen @IsT4Class @AnySpaceClass @AnyFiberClass (k + 1) Y

/-- Countable productivity of `MOBI₁` (Nagami) [van-mill-reed-1990-open-problems, Ch. 12,
Problem 2 (?363), p. 224; Type A (ZFC)]. Is every countable product of spaces in `MOBI₁` again
in `MOBI₁`? -/
def Mobi1CountablyProductive : Prop :=
  ∀ (X : ℕ → Type) [∀ n, TopologicalSpace (X n)],
    (∀ n, InMobi @IsT1Class @AnySpaceClass @AnyFiberClass (X n)) →
    InMobi @IsT1Class @AnySpaceClass @AnyFiberClass (∀ n, X n)

/-- Countable productivity of `MOBI₂` (Nagami) [van-mill-reed-1990-open-problems, Ch. 12,
Problem 2 (?363), p. 224; Type A (ZFC)]. Is every countable product of spaces in `MOBI₂` again
in `MOBI₂`? -/
def Mobi2CountablyProductive : Prop :=
  ∀ (X : ℕ → Type) [∀ n, TopologicalSpace (X n)],
    (∀ n, InMobi @IsT2Class @AnySpaceClass @AnyFiberClass (X n)) →
    InMobi @IsT2Class @AnySpaceClass @AnyFiberClass (∀ n, X n)

/-- Countable productivity of `MOBI₃` (Nagami) [van-mill-reed-1990-open-problems, Ch. 12,
Problem 2 (?363), p. 224; Type A (ZFC)]. Is every countable product of spaces in `MOBI₃` again
in `MOBI₃`? -/
def Mobi3CountablyProductive : Prop :=
  ∀ (X : ℕ → Type) [∀ n, TopologicalSpace (X n)],
    (∀ n, InMobi @IsT3Class @AnySpaceClass @AnyFiberClass (X n)) →
    InMobi @IsT3Class @AnySpaceClass @AnyFiberClass (∀ n, X n)

/-- Countable productivity of `MOBI₄` (Nagami) [van-mill-reed-1990-open-problems, Ch. 12,
Problem 2 (?363), p. 224; Type C (Consistency)]. Is every countable product of spaces in `MOBI₄`
again in `MOBI₄`? -/
def Mobi4CountablyProductive : Prop :=
  ∀ (X : ℕ → Type) [∀ n, TopologicalSpace (X n)],
    (∀ n, InMobi @IsT4Class @AnySpaceClass @AnyFiberClass (X n)) →
    InMobi @IsT4Class @AnySpaceClass @AnyFiberClass (∀ n, X n)

/-- Perfect-map invariance of `MOBI₁` (Arhangel'skii) [van-mill-reed-1990-open-problems, Ch. 12,
Problem 3 (?364), p. 225; Type A (ZFC)]. Is every `T₁` perfect image of a space in `MOBI₁` again
in `MOBI₁`? -/
def Mobi1InvariantUnderPerfectMaps : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    InMobi @IsT1Class @AnySpaceClass @AnyFiberClass X → T1Space Y →
    ∀ f : X → Y, IsPerfectMap f → (∀ y, T2Space ↥(f ⁻¹' {y})) →
    InMobi @IsT1Class @AnySpaceClass @AnyFiberClass Y

/-- Perfect-map invariance of `MOBI₂` (Arhangel'skii) [van-mill-reed-1990-open-problems, Ch. 12,
Problem 3 (?364), p. 225; Type A (ZFC)]. Is every Hausdorff perfect image of a space in `MOBI₂`
again in `MOBI₂`? -/
def Mobi2InvariantUnderPerfectMaps : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    InMobi @IsT2Class @AnySpaceClass @AnyFiberClass X → T2Space Y →
    ∀ f : X → Y, IsPerfectMap f →
    InMobi @IsT2Class @AnySpaceClass @AnyFiberClass Y

/-- Perfect-map invariance of `MOBI₃` (Arhangel'skii) [van-mill-reed-1990-open-problems, Ch. 12,
Problem 3 (?364), p. 225; Type A (ZFC)]. Is every regular `T₁` perfect image of a space in `MOBI₃`
again in `MOBI₃`? -/
def Mobi3InvariantUnderPerfectMaps : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    InMobi @IsT3Class @AnySpaceClass @AnyFiberClass X → RegularSpace Y → T1Space Y →
    ∀ f : X → Y, IsPerfectMap f →
    InMobi @IsT3Class @AnySpaceClass @AnyFiberClass Y

/-- Perfect-map invariance of `MOBI₄` (Arhangel'skii) [van-mill-reed-1990-open-problems, Ch. 12,
Problem 3 (?364), p. 225; Type C (Consistency)]. Is every normal `T₁` perfect image of a space in
`MOBI₄` again in `MOBI₄`? -/
def Mobi4InvariantUnderPerfectMaps : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    InMobi @IsT4Class @AnySpaceClass @AnyFiberClass X → NormalSpace Y → T1Space Y →
    ∀ f : X → Y, IsPerfectMap f →
    InMobi @IsT4Class @AnySpaceClass @AnyFiberClass Y

/-- Characterization of `MOBI₁` via point-countable bases [van-mill-reed-1990-open-problems,
Ch. 12, Problem 5(1) (?366), p. 225; Type A (ZFC)]. Does every `T₁` space with a point-countable
base belong to `MOBI₁`? -/
def Mobi1AllPointCountableBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → HasPointCountableBase X →
    InMobi @IsT1Class @AnySpaceClass @AnyFiberClass X

/-- Characterization of `MOBI₂` via point-countable bases [van-mill-reed-1990-open-problems,
Ch. 12, Problem 5(2) (?366), p. 225; Type A (ZFC)]. Does every Hausdorff space with a
point-countable base belong to `MOBI₂`? -/
def Mobi2AllHausdorffPointCountableBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → HasPointCountableBase X →
    InMobi @IsT2Class @AnySpaceClass @AnyFiberClass X

/-- Characterization of `MOBI₃` via point-countable bases of countable order
[van-mill-reed-1990-open-problems, Ch. 12, Problem 5(3) (?366), p. 225; Type A (ZFC)]. Does every
regular `T₁` space with a point-countable base of countable order belong to `MOBI₃`? -/
def Mobi3AllRegularPointCountableBco : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → HasPointCountableBco X →
    InMobi @IsT3Class @AnySpaceClass @AnyFiberClass X

/-- Characterization of `MOBI₄` via perfectly normal point-countable BCO spaces
[van-mill-reed-1990-open-problems, Ch. 12, Problem 5(4) (?366), p. 225; Type C (Consistency)].
Does every perfectly normal `T₁` space with a point-countable base of countable order belong to
`MOBI₄`? -/
def Mobi4AllPerfectlyNormalPointCountableBco : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    PerfectlyNormalSpace X → T1Space X → HasPointCountableBco X →
    InMobi @IsT4Class @AnySpaceClass @AnyFiberClass X

/-- Hausdorff spaces in `MOBI₁` belong to `MOBI₂` [van-mill-reed-1990-open-problems, Ch. 12,
Problem 6 (?367), p. 225; Type A (ZFC)]. Is every Hausdorff space in `MOBI₁` also in `MOBI₂`? -/
def Mobi1HausdorffInMobi2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → InMobi @IsT1Class @AnySpaceClass @AnyFiberClass X →
    InMobi @IsT2Class @AnySpaceClass @AnyFiberClass X

/-- Second-generation collapse of `MOBI₃(σ-locally separable)` [van-mill-reed-1990-open-problems,
Ch. 12, Problem 7(a) (?368), p. 226; Type A (ZFC)]. Does `MOBI₃(σ-locally separable)` coincide
with its second generation? -/
def Mobi3SigmaLocallySeparableSecondGen : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT3Class @IsSigmaLocallySeparable @AnyFiberClass Y →
    InMobiGen @IsT3Class @IsSigmaLocallySeparable @AnyFiberClass 2 Y

/-- Bounded generation height for `MOBI₃(σ-locally separable)` [van-mill-reed-1990-open-problems,
Ch. 12, Problem 7(b) (?368), p. 226; Type A (ZFC)]. Does there exist `k` such that
`MOBI₃(σ-locally separable)` equals its `k`-th generation? -/
def Mobi3SigmaLocallySeparableBoundedGen : Prop :=
  ∃ k : ℕ, ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT3Class @IsSigmaLocallySeparable @AnyFiberClass Y →
    InMobiGen @IsT3Class @IsSigmaLocallySeparable @AnyFiberClass (k + 1) Y

/-- Characterization of `MOBI₃(σ-locally separable)` via closure-preserving separable covers
[van-mill-reed-1990-open-problems, Ch. 12, Problem 7 discussion, p. 226; Type A (ZFC)]. Does every
regular `T₁` space with a point-countable base of countable order and a closure-preserving closed
cover by separable sets belong to `MOBI₃(σ-locally separable)`? -/
def Mobi3SigmaLocallySeparableCharacterization : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    RegularSpace Y → T1Space Y → HasPointCountableBco Y →
    HasClosurePreservingClosedSeparableCover Y →
    InMobi @IsT3Class @IsSigmaLocallySeparable @AnyFiberClass Y

/-- Second-generation collapse of `MOBI₁(separable)` [van-mill-reed-1990-open-problems, Ch. 12,
Problem 7 remark, p. 227; Type A (ZFC)]. Does `MOBI₁(separable)` equal its second generation? -/
def Mobi1SeparableSecondGen : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT1Class @IsSeparableClass @AnyFiberClass Y →
    InMobiGen @IsT1Class @IsSeparableClass @AnyFiberClass 2 Y

/-- Second-generation collapse of `MOBI₂(separable)` [van-mill-reed-1990-open-problems, Ch. 12,
Problem 7 remark, p. 227; Type A (ZFC)]. Does `MOBI₂(separable)` equal its second generation? -/
def Mobi2SeparableSecondGen : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT2Class @IsSeparableClass @AnyFiberClass Y →
    InMobiGen @IsT2Class @IsSeparableClass @AnyFiberClass 2 Y

/-- Bounded generation height for `MOBI₁(separable)` [van-mill-reed-1990-open-problems, Ch. 12,
Problem 7 remark, p. 227; Type A (ZFC)]. Does there exist `k` such that `MOBI₁(separable)` equals
its `k`-th generation? -/
def Mobi1SeparableBoundedGen : Prop :=
  ∃ k : ℕ, ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT1Class @IsSeparableClass @AnyFiberClass Y →
    InMobiGen @IsT1Class @IsSeparableClass @AnyFiberClass (k + 1) Y

/-- Bounded generation height for `MOBI₂(separable)` [van-mill-reed-1990-open-problems, Ch. 12,
Problem 7 remark, p. 227; Type A (ZFC)]. Does there exist `k` such that `MOBI₂(separable)` equals
its `k`-th generation? -/
def Mobi2SeparableBoundedGen : Prop :=
  ∃ k : ℕ, ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT2Class @IsSeparableClass @AnyFiberClass Y →
    InMobiGen @IsT2Class @IsSeparableClass @AnyFiberClass (k + 1) Y

/-- Preservation of metacompactness by open-bicompact maps between perfectly normal spaces
[van-mill-reed-1990-open-problems, Ch. 12, Problem 9 (?370), p. 227; Type A (ZFC)]. Must every
open-bicompact image of a perfectly normal `T₁` metacompact space onto a perfectly normal `T₁`
space be metacompact? -/
def MobiOpenCompactPerfectlyNormalPreservesMetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    PerfectlyNormalSpace X → T1Space X → MetacompactSpace X →
    PerfectlyNormalSpace Y → T1Space Y →
    ∀ f : X → Y, IsOpenBicompactMap f → MetacompactSpace Y

/-- Submetacompactness of open-bicompact images of perfectly normal metacompact spaces
[van-mill-reed-1990-open-problems, Ch. 12, Problem 9 discussion, p. 227; Type A (ZFC)]. Must every
open-bicompact image (into a perfectly normal `T₁` space) of a perfectly normal `T₁` metacompact
space be submetacompact? -/
def MobiOpenCompactPerfectlyNormalMetacompactSubmetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    PerfectlyNormalSpace X → T1Space X → MetacompactSpace X →
    PerfectlyNormalSpace Y → T1Space Y →
    ∀ f : X → Y, IsOpenBicompactMap f → IsSubmetacompact Y

/-- Weak submetacompactness of open-bicompact images of perfectly normal metacompact spaces
[van-mill-reed-1990-open-problems, Ch. 12, Problem 9 discussion, p. 227; Type A (ZFC)]. Must every
open-bicompact image (into a perfectly normal `T₁` space) of a perfectly normal `T₁` metacompact
space be weakly submetacompact? -/
def MobiOpenCompactPerfectlyNormalMetacompactWeaklySubmetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    PerfectlyNormalSpace X → T1Space X → MetacompactSpace X →
    PerfectlyNormalSpace Y → T1Space Y →
    ∀ f : X → Y, IsOpenBicompactMap f → IsWeaklySubmetacompact Y

/-- Developability of the second generation of `MOBI₄` [van-mill-reed-1990-open-problems, Ch. 12,
Problem 9 discussion, p. 227; Type C (Consistency)]. Is every space in the second generation of
`MOBI₄` developable? -/
def Mobi4SecondGenDevelopable : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobiGen @IsT4Class @AnySpaceClass @AnyFiberClass 2 Y →
    IsDevelopableSpace Y

/-- Metacompactness of `MOBI₄(scattered)` [van-mill-reed-1990-open-problems, Ch. 12, Problem 10
(?371), p. 227; Type C (Consistency)]. Is every space in `MOBI₄(scattered)` metacompact? -/
def Mobi4ScatteredMetacompact : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT4Class @IsScatteredClass @AnyFiberClass Y →
    MetacompactSpace Y

/-- Open-bicompact images of normal metacompact scattered spaces of height 3
[van-mill-reed-1990-open-problems, Ch. 12, Problem 10 discussion, p. 227; Type A (ZFC)]. Does
every open-bicompact map from a normal `T₁` metacompact scattered space of Cantor–Bendixson height
at most 3 onto a normal `T₁` space preserve metacompactness? -/
def MobiOpenCompactHeight3ScatteredPreservesMetacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    NormalSpace X → T1Space X → MetacompactSpace X → ScatteredSpace X →
    iteratedDerivedSet (univ : Set X) (3 : Ordinal.{0}) = ∅ →
    NormalSpace Y → T1Space Y →
    ∀ f : X → Y, IsOpenBicompactMap f → MetacompactSpace Y

/-- First-generation collapse of `MOBI₄(scattered)` [van-mill-reed-1990-open-problems, Ch. 12,
Problem 10 discussion, p. 227; Type C (Consistency)]. Does every space in `MOBI₄(scattered)` lie
in the first generation of `MOBI₄(scattered)`? -/
def Mobi4ScatteredEqualsFirstGen : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobi @IsT4Class @IsScatteredClass @AnyFiberClass Y →
    InMobiGen @IsT4Class @IsScatteredClass @AnyFiberClass 1 Y

/-- Second generation of `MOBI_{1,S}` equals second generation of `MOBI_{1,I}`
[van-mill-reed-1990-open-problems, Ch. 12, Problem 11 (?372), p. 228; Type A (ZFC)]. Does every
space in the second generation of `MOBI_{1,I}` (fibers with isolated points) belong to the second
generation of `MOBI_{1,S}` (scattered fibers)? -/
def Mobi1ScatteredVsIsolatedFibersSecondGen : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobiGen @IsT1Class @AnySpaceClass @HasIsolatedPointFiber 2 Y →
    InMobiGen @IsT1Class @AnySpaceClass @IsScatteredFiber 2 Y

/-- Second generation of `MOBI_{2,S}` equals second generation of `MOBI_{2,I}`
[van-mill-reed-1990-open-problems, Ch. 12, Problem 11 (?372), p. 228; Type A (ZFC)]. Does every
space in the second generation of `MOBI_{2,I}` belong to the second generation of `MOBI_{2,S}`? -/
def Mobi2ScatteredVsIsolatedFibersSecondGen : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobiGen @IsT2Class @AnySpaceClass @HasIsolatedPointFiber 2 Y →
    InMobiGen @IsT2Class @AnySpaceClass @IsScatteredFiber 2 Y

/-- Second generation of `MOBI_{3,S}` equals second generation of `MOBI_{3,I}`
[van-mill-reed-1990-open-problems, Ch. 12, Problem 11 (?372), p. 228; Type A (ZFC)]. Does every
space in the second generation of `MOBI_{3,I}` belong to the second generation of `MOBI_{3,S}`? -/
def Mobi3ScatteredVsIsolatedFibersSecondGen : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobiGen @IsT3Class @AnySpaceClass @HasIsolatedPointFiber 2 Y →
    InMobiGen @IsT3Class @AnySpaceClass @IsScatteredFiber 2 Y

/-- Second generation of `MOBI_{4,S}` equals second generation of `MOBI_{4,I}`
[van-mill-reed-1990-open-problems, Ch. 12, Problem 11 (?372), p. 228; Type C (Consistency)]. Does
every space in the second generation of `MOBI_{4,I}` belong to the second generation of
`MOBI_{4,S}`? -/
def Mobi4ScatteredVsIsolatedFibersSecondGen : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    InMobiGen @IsT4Class @AnySpaceClass @HasIsolatedPointFiber 2 Y →
    InMobiGen @IsT4Class @AnySpaceClass @IsScatteredFiber 2 Y

/-! ## Section 2: Chapter 13 — Perfect Ordered Spaces (Bennett–Lutzer) -/

/-- Maurice–van Wouwe's problem for LOTS [van-mill-reed-1990-open-problems, Ch. 13, Question 2
(?374), p. 234; Type C (Consistency)]. Does there exist in ZFC a perfect linearly ordered
topological space (LOTS) that admits no `σ`-closed-discrete dense subset? -/
def MauriceVanWouwePerfectLotsNoSigmaDiscreteDense : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsLots X ∧ IsPerfectTopSpace X ∧ ¬ HasSigmaClosedDiscreteDense X

/-- Heath's problem for generalized ordered spaces [van-mill-reed-1990-open-problems, Ch. 13,
Question 3 & Prop. 3.4 (?375), pp. 234–235; Type C (Consistency)]. Does there exist in ZFC a
perfect generalized ordered (GO) space with a point-countable base that is not metrizable? -/
def HeathPerfectGoPointCountableBaseNonMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsGOSpace X ∧ IsPerfectTopSpace X ∧ HasPointCountableBase X ∧ ¬ MetrizableSpace X

/-- Perfection of compact LOTS with hereditary `σ`-minimal bases [van-mill-reed-1990-open-problems,
Ch. 13, Section 5, p. 235; Type A (ZFC)]. Must a compact LOTS in which every subspace admits a
`σ`-minimal base be perfect (every closed set is `G_δ`)? -/
def BennettLutzerCompactLotsHereditarySigmaMinimalPerfect : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → IsLots X →
    (∀ Y : Set X, HasSigmaMinimalBase ↥Y) →
    IsPerfectTopSpace X

/-- Dense embedding of perfect GO-spaces into perfect LOTS [van-mill-reed-1990-open-problems,
Ch. 13, Question 1 discussion, p. 233; Type A (ZFC)]. Can every perfect generalized ordered space
be embedded as a dense subspace of some perfect LOTS? -/
def BennettLutzerPerfectGoDenseInPerfectLots : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsGOSpace X → IsPerfectTopSpace X →
    ∃ (L : Type) (_ : TopologicalSpace L) (f : X → L),
      IsLots L ∧ IsPerfectTopSpace L ∧ IsEmbedding f ∧ Dense (range f)

/-! ## Section 3: Chapter 31 — Problems in `C_p`-Theory (Arhangel'skii) -/

/-- Uniform equivalence of `X` and `X⁺` for infinite Tychonoff spaces
[van-mill-reed-1990-open-problems, Ch. 31, Problem 2 remark, p. 604; Type A (ZFC)]. For every
infinite Tychonoff space `X`, are `X` and `X ⊕ Unit` `u`-equivalent (is `C_p(X)` uniformly
homeomorphic to `C_p(X) × ℝ`)? -/
def CpProdRealUniformHomeoGeneral : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → AreUEquivalent X (X ⊕ Unit)

/-- Uniform equivalence of `X` and `X⁺` for infinite compacta [van-mill-reed-1990-open-problems,
Ch. 31, Problem 2 remark, p. 604; Type A (ZFC)]. For every infinite compact Hausdorff space `X`,
are `X` and `X ⊕ Unit` `u`-equivalent? -/
def CpProdRealUniformHomeoCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → T2Space X →
    AreUEquivalent X (X ⊕ Unit)

/-- Uniform equivalence of `C_p(X)` with its square for compact metrizable `X`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 4 variant, p. 605; Type A (ZFC)]. For every
infinite compact metrizable space `X`, is `C_p(X)` uniformly homeomorphic to `C_p(X) × C_p(X)`
(i.e., are `X` and `X ⊕ X` `u`-equivalent)? -/
def CpSquareUniformHomeoCompactMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → MetrizableSpace X →
    AreUEquivalent X (X ⊕ X)

/-- Continuous surjection from `C_p(X)` onto `C_p(X)²` for infinite metrizable `X`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 5 metrizable case, p. 605; Type A (ZFC)].
For every infinite metrizable space `X`, does `C_p(X)` map continuously onto `C_p(X) × C_p(X)`? -/
def CpContinuousSurjectionOntoSquareMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → MetrizableSpace X →
    ∃ f : CpSpace X → CpSpace X × CpSpace X, Continuous f ∧ Surjective f

/-- Continuous surjection from `C_p(X)` onto `C_p(X)²` for compact metrizable `X`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 5 compact metrizable case, p. 605;
Type A (ZFC)]. For every infinite compact metrizable space `X`, does `C_p(X)` map continuously
onto `C_p(X) × C_p(X)`? -/
def CpContinuousSurjectionOntoSquareCompactMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → MetrizableSpace X →
    ∃ f : CpSpace X → CpSpace X × CpSpace X, Continuous f ∧ Surjective f

/-- Collectionwise normality of normal `C_p(X, {0, 1})` for compact zero-dimensional `X`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 8 compact case (?1033), p. 606; Type A (ZFC)].
For every zero-dimensional compact Hausdorff space `X`, if `C_p(X, {0, 1})` is normal, must it be
collectionwise normal? -/
def CpBoolCompactNormalImpliesCwn : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → ZeroDimensionalSpace X →
    NormalSpace {f : X → Bool // Continuous f} →
    IsCollectionwiseNormal {f : X → Bool // Continuous f}

/-- Closed embedding of the Sorgenfrey line into a Lindelöf linear topological space
[van-mill-reed-1990-open-problems, Ch. 31, Problem 10 (?1035), p. 606; Type A (ZFC)]. Does the
Sorgenfrey line embed as a closed subspace of some Lindelöf Hausdorff real topological vector
space? -/
def SorgenfreyLineClosedInLindelofTvs : Prop :=
  ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E)
    (f : SorgenfreyLine → E),
    IsRealTvs E ∧ LindelofSpace E ∧ IsClosedEmbedding f

/-- Closed embedding of the Sorgenfrey line into a Lindelöf locally convex space
[van-mill-reed-1990-open-problems, Ch. 31, Problem 10 locally convex case (?1035), pp. 606–607;
Type A (ZFC)]. Does the Sorgenfrey line embed as a closed subspace of some Lindelöf Hausdorff
locally convex real topological vector space? -/
def SorgenfreyLineClosedInLindelofLctvs : Prop :=
  ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E)
    (f : SorgenfreyLine → E),
    IsLocallyConvexRealTvs E ∧ LindelofSpace E ∧ IsClosedEmbedding f

/-- Closed embedding of every Lindelöf space into a Lindelöf linear topological space
[van-mill-reed-1990-open-problems, Ch. 31, Problem 11 (?1036), p. 606; Type A (ZFC)]. Does every
Lindelöf Tychonoff space embed as a closed subspace of some Lindelöf Hausdorff real topological
vector space? -/
def EveryLindelofClosedInLindelofTvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : X → E),
      IsRealTvs E ∧ LindelofSpace E ∧ IsClosedEmbedding f

/-- Closed embedding of every Lindelöf space into a Lindelöf locally convex space
[van-mill-reed-1990-open-problems, Ch. 31, Problem 11 locally convex case (?1036), pp. 606–607;
Type A (ZFC)]. Does every Lindelöf Tychonoff space embed as a closed subspace of some Lindelöf
Hausdorff locally convex real topological vector space? -/
def EveryLindelofClosedInLindelofLctvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : X → E),
      IsLocallyConvexRealTvs E ∧ LindelofSpace E ∧ IsClosedEmbedding f

/-- Closed embedding of every paracompact space into a paracompact linear topological space
[van-mill-reed-1990-open-problems, Ch. 31, Problem 12 (?1037), p. 606; Type A (ZFC)]. Does every
paracompact Hausdorff space embed as a closed subspace of some paracompact Hausdorff real
topological vector space? -/
def EveryParacompactClosedInParacompactTvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → T2Space X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : X → E),
      IsRealTvs E ∧ ParacompactSpace E ∧ IsClosedEmbedding f

/-- Closed embedding of every paracompact space into a paracompact locally convex space
[van-mill-reed-1990-open-problems, Ch. 31, Problem 12 locally convex case (?1037), pp. 606–607;
Type A (ZFC)]. Does every paracompact Hausdorff space embed as a closed subspace of some
paracompact Hausdorff locally convex real topological vector space? -/
def EveryParacompactClosedInParacompactLctvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → T2Space X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : X → E),
      IsLocallyConvexRealTvs E ∧ ParacompactSpace E ∧ IsClosedEmbedding f

/-- Closed embedding of every normal space into a normal linear topological space
[van-mill-reed-1990-open-problems, Ch. 31, Problem 13 (?1038), p. 607; Type A (ZFC)]. Does every
normal `T₁` space embed as a closed subspace of some normal Hausdorff real topological vector
space? -/
def EveryNormalClosedInNormalTvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    NormalSpace X → T1Space X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : X → E),
      IsRealTvs E ∧ NormalSpace E ∧ IsClosedEmbedding f

/-- Closed embedding of every normal space into a normal locally convex space
[van-mill-reed-1990-open-problems, Ch. 31, Problem 13 locally convex case (?1038), p. 607;
Type A (ZFC)]. Does every normal `T₁` space embed as a closed subspace of some normal Hausdorff
locally convex real topological vector space? -/
def EveryNormalClosedInNormalLctvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    NormalSpace X → T1Space X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : X → E),
      IsLocallyConvexRealTvs E ∧ NormalSpace E ∧ IsClosedEmbedding f

/-- Closed embedding of every collectionwise normal space into a collectionwise normal linear
topological space [van-mill-reed-1990-open-problems, Ch. 31, Problem 14 (?1039), p. 607;
Type A (ZFC)]. Does every collectionwise normal `T₁` space embed as a closed subspace of some
collectionwise normal Hausdorff real topological vector space? -/
def EveryCwnClosedInCwnTvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsCollectionwiseNormal X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : X → E),
      IsRealTvs E ∧ IsCollectionwiseNormal E ∧ IsClosedEmbedding f

/-- Closed embedding of every collectionwise normal space into a collectionwise normal locally
convex space [van-mill-reed-1990-open-problems, Ch. 31, Problem 14 locally convex case (?1039),
p. 607; Type A (ZFC)]. Does every collectionwise normal `T₁` space embed as a closed subspace of
some collectionwise normal Hausdorff locally convex real topological vector space? -/
def EveryCwnClosedInCwnLctvs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsCollectionwiseNormal X →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : X → E),
      IsLocallyConvexRealTvs E ∧ IsCollectionwiseNormal E ∧ IsClosedEmbedding f

/-- Closed embedding of every collectionwise normal space into a normal `C_p(Y)`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 14 discussion, p. 607; Type A (ZFC)]. Does
every collectionwise normal `T₁` space embed as a closed subspace of `C_p(Y)` for some Tychonoff
space `Y` with `C_p(Y)` normal? -/
def EveryCwnClosedInNormalCp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsCollectionwiseNormal X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → CpSpace Y),
      T35Space Y ∧ NormalSpace (CpSpace Y) ∧ IsClosedEmbedding f

/-- Embedding of countably tight spaces into countably tight `C_p(X)`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 15 subspace case (?1040), p. 607;
Type A (ZFC)]. Does every Tychonoff space of countable tightness embed as a subspace of `C_p(X)`
for some Tychonoff `X` whose `C_p(X)` has countable tightness? -/
def CountableTightnessEmbedsInCountablyTightCp : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → CountablyTightSpace Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : Y → CpSpace X),
      T35Space X ∧ CountablyTightSpace (CpSpace X) ∧ IsEmbedding f

/-- Embedding of countably tight spaces into `C_p(X)` for Lindelöf `X`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 16 subspace case (?1041), p. 607;
Type A (ZFC)]. Does every Tychonoff space of countable tightness embed as a subspace of `C_p(X)`
for some Lindelöf Tychonoff space `X`? -/
def CountableTightnessEmbedsInCpOfLindelof : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → CountablyTightSpace Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : Y → CpSpace X),
      T35Space X ∧ LindelofSpace X ∧ IsEmbedding f

/-- Embedding of countably tight spaces into countably tight linear topological spaces
[van-mill-reed-1990-open-problems, Ch. 31, Problem 17 subspace case (?1042), p. 607;
Type A (ZFC)]. Does every Tychonoff space of countable tightness embed as a subspace of some
Hausdorff real topological vector space of countable tightness? -/
def CountableTightnessEmbedsInCountablyTightTvs : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → CountablyTightSpace Y →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : Y → E),
      IsRealTvs E ∧ CountablyTightSpace E ∧ IsEmbedding f

/-- Closed embedding of countably tight spaces into countably tight linear topological spaces
[van-mill-reed-1990-open-problems, Ch. 31, Problem 17 closed case (?1042), p. 607;
Type A (ZFC)]. Does every Tychonoff space of countable tightness embed as a closed subspace of
some Hausdorff real topological vector space of countable tightness? -/
def CountableTightnessClosedInCountablyTightTvs : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → CountablyTightSpace Y →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : Y → E),
      IsRealTvs E ∧ CountablyTightSpace E ∧ IsClosedEmbedding f

/-- Closed embedding of countably tight spaces into countably tight locally convex spaces
[van-mill-reed-1990-open-problems, Ch. 31, Problem 17 locally convex case (?1042), p. 607;
Type A (ZFC)]. Does every Tychonoff space of countable tightness embed as a closed subspace of
some Hausdorff locally convex real topological vector space of countable tightness? -/
def CountableTightnessClosedInCountablyTightLctvs : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    T35Space Y → CountablyTightSpace Y →
    ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E) (f : Y → E),
      IsLocallyConvexRealTvs E ∧ CountablyTightSpace E ∧ IsClosedEmbedding f

/-- Higher-cardinal hereditary Lindelöf powers of `C_p(X)` (Velichko–Arhangel'skii)
[van-mill-reed-1990-open-problems, Ch. 31, Problem 18 higher-cardinal remark, p. 608;
Type C (Consistency)]. For every infinite cardinal `κ` and Tychonoff space `X`, if
`hL(C_p(X)) ≤ κ`, must `hL(C_p(X)^n) ≤ κ` for every finite `n`? -/
def CpHereditarilyLindelofHigherCardFinitePowers : Prop :=
  ∀ (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X],
    ℵ₀ ≤ κ → T35Space X → topHereditaryLindelof (CpSpace X) ≤ κ →
    ∀ n : ℕ, topHereditaryLindelof (Fin n → CpSpace X) ≤ κ

/-- Higher-cardinal spread of finite powers of `C_p(X)` [van-mill-reed-1990-open-problems, Ch. 31,
Problem 19 higher-cardinal remark, p. 608; Type C (Consistency)]. For every infinite cardinal `κ`
and Tychonoff space `X`, if `s(C_p(X)) ≤ κ`, must `s(C_p(X)^n) ≤ κ` for every finite `n`? -/
def CpSpreadHigherCardFinitePowers : Prop :=
  ∀ (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X],
    ℵ₀ ≤ κ → T35Space X → topSpread (CpSpace X) ≤ κ →
    ∀ n : ℕ, topSpread (Fin n → CpSpace X) ≤ κ

/-- Weakly topologically equivalent metrizable spaces are `l`-equivalent
[van-mill-reed-1990-open-problems, Ch. 31, Problem 24 (?1049), p. 609; Type A (ZFC)]. If two
metrizable spaces each embed as a closed subspace of the other, must they be `l`-equivalent? -/
def WeaklyTopEquivMetrizableLEquiv : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    MetrizableSpace X → MetrizableSpace Y →
    AreWeaklyTopEquivalent X Y → AreLEquivalent X Y

/-- Weakly topologically equivalent compact metrizable spaces are `l`-equivalent
[van-mill-reed-1990-open-problems, Ch. 31, Problem 24 compact case (?1049), p. 609;
Type A (ZFC)]. If two compact metrizable spaces each embed as a closed subspace of the other, must
they be `l`-equivalent? -/
def WeaklyTopEquivCompactMetrizableLEquiv : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    AreWeaklyTopEquivalent X Y → AreLEquivalent X Y

/-- Weakly topologically equivalent compact metrizable spaces are `t`-equivalent
[van-mill-reed-1990-open-problems, Ch. 31, Problem 24 topological variant (?1049), p. 609;
Type A (ZFC)]. If two compact metrizable spaces each embed as a closed subspace of the other, must
they be `t`-equivalent? -/
def WeaklyTopEquivCompactMetrizableTEquiv : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    AreWeaklyTopEquivalent X Y → AreTEquivalent X Y

/-- `t`-equivalence of every nonempty compactum to one with a point of countable character
[van-mill-reed-1990-open-problems, Ch. 31, Problem 26 `t`-equivalence case (?1051), p. 610;
Type A (ZFC)]. Is every nonempty compact Hausdorff space `t`-equivalent to some compact Hausdorff
space containing a point of countable character? -/
def CompactTEquivToCompactWithFirstCountablePoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Nonempty X → CompactSpace X → T2Space X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      T35Space Y ∧ CompactSpace Y ∧ T2Space Y ∧
      (∃ y : Y, topCharacterAt Y y ≤ ℵ₀) ∧ AreTEquivalent X Y

/-- Higher-cardinal tightness bound for compact subspaces of `C_p(X)`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 28 higher-cardinal remark, p. 610;
Type C (Consistency)]. For every infinite cardinal `κ`, Tychonoff space `X` with `L(X) ≤ κ`, and
compact subspace `K ⊆ C_p(X)`, must `t(K) ≤ κ`? -/
def CompactSubspaceOfCpLindelofDegreeTightness : Prop :=
  ∀ (κ : Cardinal.{0}) (X : Type) [TopologicalSpace X],
    ℵ₀ ≤ κ → T35Space X → topLindelofDegree X ≤ κ →
    ∀ K : Set (CpSpace X), IsCompact K → topTightness ↥K ≤ κ

/-- Perfect images of co-Lindelöf spaces are co-Lindelöf [van-mill-reed-1990-open-problems,
Ch. 31, Problem 30 perfect-map remark, p. 611; Type A (ZFC)]. Is every Tychonoff image of a
co-Lindelöf space under a perfect mapping again co-Lindelöf? -/
def CoLindelofPerfectImage : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    IsCoLindelof Y → T35Space Z →
    ∀ g : Y → Z, IsPerfectMap g → IsCoLindelof Z

/-- Equality of tightness for `t`-equivalent compact Hausdorff spaces
[van-mill-reed-1990-open-problems, Ch. 31, Problem 32 (?1057), p. 611; Type A (ZFC)]. If `X` and
`Y` are `t`-equivalent compact Hausdorff spaces, must `t(X) = t(Y)`? -/
def TEquivTwoCompactsTightnessEqual : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → CompactSpace X → T2Space X →
    T35Space Y → CompactSpace Y → T2Space Y →
    AreTEquivalent X Y → topTightness X = topTightness Y

/-- `l`-equivalence of `X` and `X × (ω + 1)` for infinite compact metrizable `X`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 38 `l`-equivalence case (?1063), p. 612;
Type A (ZFC)]. For every infinite compact metrizable space `X`, are `X` and `X × OnePoint ℕ`
`l`-equivalent? -/
def CompactMetrizableLEquivProdConvergentSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → MetrizableSpace X →
    AreLEquivalent X (X × OnePoint ℕ)

/-- `u`-equivalence of `X` and `X × (ω + 1)` for infinite compact metrizable `X`
[van-mill-reed-1990-open-problems, Ch. 31, Problem 38 uniform variant (?1063), p. 612;
Type A (ZFC)]. For every infinite compact metrizable space `X`, are `X` and `X × OnePoint ℕ`
`u`-equivalent? -/
def CompactMetrizableUEquivProdConvergentSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → CompactSpace X → MetrizableSpace X →
    AreUEquivalent X (X × OnePoint ℕ)

/-! ## Section 4: Chapter 32 — Cantor Product Measures, Two-Point Sets, and Borel Matchings
(Mauldin) -/

/-- Exact topological equivalence class `E(r)` for the root of `r³ + r² - 1 = 0`
[van-mill-reed-1990-open-problems, Ch. 32, Problem 1.7(a) (?1066), p. 621; Type A (ZFC)]. Let
`r ∈ (0, 1)` be the unique real root of `r³ + r² - 1 = 0`. Does the set `E(r)` of parameters
`s ∈ [0, 1]` whose Bernoulli product measure `μ(s)` on `{0, 1}^ℕ` is homeomorphic to `μ(r)`
consist of exactly `{r, 1 - r, r², 1 - r²}`? -/
def MauldinCantorMeasureEqClassPlasticRoot : Prop :=
  ∀ r : ℝ, 0 < r → r < 1 → r ^ 3 + r ^ 2 - 1 = 0 →
    {s : ℝ | 0 ≤ s ∧ s ≤ 1 ∧ BernoulliHomeomorphic r s} =
      {r, 1 - r, r ^ 2, 1 - r ^ 2}

/-- Exact mutual-continuous-image class `F(r)` for the root of `r³ + r² - 1 = 0`
[van-mill-reed-1990-open-problems, Ch. 32, Problem 1.7(b) (?1066), p. 621; Type A (ZFC)]. Let
`r ∈ (0, 1)` be the unique real root of `r³ + r² - 1 = 0`. Does the set `F(r)` of parameters
`s ∈ [0, 1]` such that `μ(r)` and `μ(s)` are continuous images of each other on `{0, 1}^ℕ`
consist of exactly `{r, 1 - r, r², 1 - r²}`? -/
def MauldinCantorMeasureContEquivClassPlasticRoot : Prop :=
  ∀ r : ℝ, 0 < r → r < 1 → r ^ 3 + r ^ 2 - 1 = 0 →
    {s : ℝ | 0 ≤ s ∧ s ≤ 1 ∧
      BernoulliContinuousImage r s ∧ BernoulliContinuousImage s r} =
      {r, 1 - r, r ^ 2, 1 - r ^ 2}

/-- Finiteness of each topological equivalence class `E(r)` of Bernoulli measures on `{0, 1}^ℕ`
[van-mill-reed-1990-open-problems, Ch. 32, Problem 1.8 (?1067), p. 621; Type A (ZFC)]. For every
`r ∈ [0, 1]`, are there only finitely many `s ∈ [0, 1]` such that `μ(s)` and `μ(r)` are
homeomorphic on `{0, 1}^ℕ`? -/
def MauldinCantorMeasureHomeoClassFinite : Prop :=
  ∀ r : ℝ, 0 ≤ r → r ≤ 1 →
    {s : ℝ | 0 ≤ s ∧ s ≤ 1 ∧ BernoulliHomeomorphic r s}.Finite

/-- Finiteness of each mutual-continuous-image class `F(r)` of Bernoulli measures on `{0, 1}^ℕ`
[van-mill-reed-1990-open-problems, Ch. 32, Problem 1.8 continuous-image counterpart (?1067),
p. 621; Type A (ZFC)]. For every `r ∈ [0, 1]`, are there only finitely many `s ∈ [0, 1]` such that
`μ(r)` and `μ(s)` are continuous images of each other on `{0, 1}^ℕ`? -/
def MauldinCantorMeasureMutualContClassFinite : Prop :=
  ∀ r : ℝ, 0 ≤ r → r ≤ 1 →
    {s : ℝ | 0 ≤ s ∧ s ≤ 1 ∧
      BernoulliContinuousImage r s ∧ BernoulliContinuousImage s r}.Finite

/-- Existence of a Borel two-point set in the Euclidean plane [van-mill-reed-1990-open-problems,
Ch. 32, Problem 2.1(a) (?1068), p. 622; Type A (ZFC)]. Does there exist a Borel subset `M ⊆ ℝ²`
that intersects every straight line in exactly two points? -/
def MauldinBorelTwoPointSetInPlane : Prop :=
  ∃ M : Set (ℝ × ℝ), IsBorelSet M ∧ IsTwoPointSet M

/-- Existence of a `G_δ` two-point set in the Euclidean plane [van-mill-reed-1990-open-problems,
Ch. 32, Problem 2.1(b) (?1068), p. 622; Type A (ZFC)]. Does there exist a `G_δ` subset `M ⊆ ℝ²`
that intersects every straight line in exactly two points? -/
def MauldinGDeltaTwoPointSetInPlane : Prop :=
  ∃ M : Set (ℝ × ℝ), IsGδ M ∧ IsTwoPointSet M

/-- Extendability of zero-dimensional partial two-point sets in ZFC
[van-mill-reed-1990-open-problems, Ch. 32, Problem 2.4 (?1070), p. 622; Type C (Consistency)].
Can every zero-dimensional partial two-point set in `ℝ²` be extended to a full two-point set
(without assuming the Continuum Hypothesis)? -/
def MauldinZeroDimPartialTwoPointSetExtendable : Prop :=
  ∀ P : Set (ℝ × ℝ), IsPartialTwoPointSet P → SmallInductiveDimLe 0 ↥P →
    ∃ M : Set (ℝ × ℝ), P ⊆ M ∧ IsTwoPointSet M

/-- Extendability of compact zero-dimensional partial two-point sets in ZFC
[van-mill-reed-1990-open-problems, Ch. 32, Problem 2.4 compact case (?1070), p. 622;
Type C (Consistency)]. Can every compact zero-dimensional partial two-point set in `ℝ²` be
extended to a full two-point set in ZFC? -/
def MauldinCompactZeroDimPartialTwoPointSetExtendable : Prop :=
  ∀ P : Set (ℝ × ℝ), IsCompact P → IsPartialTwoPointSet P → SmallInductiveDimLe 0 ↥P →
    ∃ M : Set (ℝ × ℝ), P ⊆ M ∧ IsTwoPointSet M

/-- Filling up comeager-fiber Borel sets in `[0, 1]²` by disjoint Borel isomorphism graphs
[van-mill-reed-1990-open-problems, Ch. 32, Problem 5.2 (?1075), p. 624; Type A (ZFC)]. If `B` is
a Borel subset of `[0, 1] × [0, 1]` every horizontal and vertical fiber of which is comeager in
`[0, 1]`, can `B` be partitioned into pairwise disjoint graphs of Borel isomorphisms of `[0, 1]`
onto `[0, 1]`? -/
def MauldinComeagerBorelSquareFilledByBorelIsoGraphs : Prop :=
  ∀ B : Set (Set.Icc (0 : ℝ) 1 × Set.Icc (0 : ℝ) 1),
    IsBorelSet B →
    (∀ x : Set.Icc (0 : ℝ) 1, IsMeagre ({y : Set.Icc (0 : ℝ) 1 | (x, y) ∈ B}ᶜ)) →
    (∀ y : Set.Icc (0 : ℝ) 1, IsMeagre ({x : Set.Icc (0 : ℝ) 1 | (x, y) ∈ B}ᶜ)) →
    ∃ (ι : Type) (f : ι → (Set.Icc (0 : ℝ) 1 ≃ Set.Icc (0 : ℝ) 1)),
      (∀ i, IsBorelIso (f i)) ∧
      (∀ i j, i ≠ j → ∀ x : Set.Icc (0 : ℝ) 1, f i x ≠ f j x) ∧
      B = ⋃ i : ι, {p : Set.Icc (0 : ℝ) 1 × Set.Icc (0 : ℝ) 1 | f i p.1 = p.2}

/-- Borel parametrization by Borel isomorphisms of Borel sets with dense `G_δ` fibres
[mauldin-schlee-1989-borel-selections, §8, Problem 4, p. 21; Type A (ZFC)]. Let `X` and `Y` be
nonempty compact perfect metrizable spaces and let `B ⊆ X × Y` be a Borel set every vertical and
every horizontal fibre of which is a dense `G_δ`. Is there a Borel map `φ : X × [0, 1] → Y` such
that, for each `x`, the map `t ↦ φ (x, t)` is a bijection of `[0, 1]` onto the fibre of `B` over
`x`, and, for each `t`, the map `x ↦ φ (x, t)` is a Borel isomorphism of `X` onto `Y`? -/
def MauldinSchleeDenseGδFibresBorelParametrizationByBorelIsos : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X] [PerfectSpace X]
    [Nonempty X] [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y] [PerfectSpace Y]
    [Nonempty Y] (B : Set (X × Y)),
    IsBorelSet B →
    (∀ x : X, IsGδ {y : Y | (x, y) ∈ B} ∧ Dense {y : Y | (x, y) ∈ B}) →
    (∀ y : Y, IsGδ {x : X | (x, y) ∈ B} ∧ Dense {x : X | (x, y) ∈ B}) →
    ∃ φ : X × Set.Icc (0 : ℝ) 1 → Y,
      (∀ U : Set Y, IsOpen U → IsBorelSet (φ ⁻¹' U)) ∧
      (∀ x : X, Set.BijOn (fun t ↦ φ (x, t)) Set.univ {y : Y | (x, y) ∈ B}) ∧
      ∀ t : Set.Icc (0 : ℝ) 1, ∃ f : X ≃ Y, IsBorelIso f ∧ ∀ x : X, f x = φ (x, t)

end TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

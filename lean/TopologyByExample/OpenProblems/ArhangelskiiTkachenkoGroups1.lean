/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.Submetrizable

/-!
# Open Problems from Arhangel'skii--Tkachenko (2008), Part 1 (Chapters 1--5)

This module exhaustively formalizes the genuinely open pure-topology problems from the
`Open Problems` subsections of Chapters 1--5 of A. V. Arhangel'skii and M. G. Tkachenko,
*Topological Groups and Related Structures* (2008), excluding problems already catalogued in
earlier open-problem modules and problems resolved between 2008 and 2026:

* **Chapter 1**: cancellation by discrete `ℤ`, punctured topological groups, dense and closed
  connected subgroups, joins of convergence group topologies, products of `G_δ`-tight and
  `G_δ`-preserving groups, and closed embeddings into normal or paracompact groups (excluding
  regular = Tychonoff for paratopological groups, solved by Banakh--Ravsky 2014/2017;
  Itzkowitz's FSIN problem, resolved in 2026; and the Lindelöf Sorgenfrey embedding already
  catalogued).
* **Chapter 2**: ultrafilter topologies on discrete groups, extremally disconnected
  paratopological groups, continuous isomorphisms onto topological groups, countably compact
  and locally pseudocompact paratopological/semitopological groups, and cancellative
  topological semigroups (excluding Wallace's semigroup problem, resolved in 2026).
* **Chapter 3**: local versus global covering and completeness properties, locally perfect
  homomorphisms, metrizability and `G_δ`-points in paratopological groups, `ω`-narrow and
  range-metrizable groups, `p`-homogeneous compacta, Raĭkov completeness under homeomorphism,
  and precompact paratopological groups (excluding Hausdorff `G_δ`-point submetrizability and
  H-closedness of the Sorgenfrey line, solved by Lin--Liu 2013; first-countable Hausdorff
  paratopological submetrizability, solved by Banakh--Ravsky 2014/2017; and quasitopological
  group structures on the Sorgenfrey line, solved by Shen 2012/2013).
* **Chapter 4**: dense countably tight and sequential subspaces of compact and countably
  compact groups, dyadic compact `G_δ` subsets, hereditarily normal and monolithic countably
  compact groups, subparacompactness of first-countable paratopological groups, Lindelöf
  P-groups, extremally disconnected subgroups and quasitopological groups, grasps in `ℝ^{ω₁}`
  and its `Σ`-product, embeddings into Fréchet-Urysohn groups, radial/nested products, and
  compactifications of groups (excluding van Douwen's problem 2021, Malykhin's problem
  2014/2020, Tkachenko's locally homeomorphic Lindelöf P-groups theorem, and problems already
  catalogued).
* **Chapter 5**: embeddings of Lindelöf groups, `ω`-narrow paratopological groups, Guran's
  `UMU = G` problem, `τ`-narrow cardinal bounds, universal groups and paratopological groups,
  `δ`-tightness, Lindelöf `Σ`-groups of countable spread, closed/open group images, cellularity
  and weak precalibers, `o`-tightness in products, stability in products, and rectifiable
  spaces (excluding regular first-countable `ω`-narrow submetrizability via Banakh--Ravsky,
  Moore paratopological groups solved by Lin--Lin 2012/2013, and problems already catalogued).

Every open problem is stated purely definitionally as a Lean 4 `Prop` with explicit separation
and algebraic standing assumptions, no unfinished proofs, and no custom axioms.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

universe u v

/-! ### Local Pure-Topology Predicates (Abbreviations) -/

/-- Two additive topological groups `G` and `H` are topologically isomorphic. -/
abbrev IsTopAddGroupIso (G H : Type u) [AddGroup G] [TopologicalSpace G]
    [AddGroup H] [TopologicalSpace H] : Prop :=
  ∃ φ : G ≃ₜ H, ∀ x y : G, φ (x + y) = φ x + φ y

/-- A space `X` has *countable `G_δ`-tightness* (`get(X) ≤ ℵ₀`) if whenever `x` lies in the
closure of a union of `G_δ`-sets, `x` already lies in the closure of a countable subfamily. -/
abbrev IsGDeltaTight (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (𝒢 : Set (Set X)) (x : X), (∀ U ∈ 𝒢, IsGδ U) → x ∈ closure (⋃₀ 𝒢) →
    ∃ ℋ ⊆ 𝒢, ℋ.Countable ∧ x ∈ closure (⋃₀ ℋ)

/-- A space `X` has *countable `δ`-tightness* (`t_δ(X) ≤ ℵ₀`) if whenever `x` lies in the
closure of a union of `G_δ`-sets, `x` lies in the closure of a countable subset of that union. -/
abbrev IsDeltaTight (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (𝒢 : Set (Set X)) (x : X), (∀ U ∈ 𝒢, IsGδ U) → x ∈ closure (⋃₀ 𝒢) →
    ∃ M : Set X, M ⊆ ⋃₀ 𝒢 ∧ M.Countable ∧ x ∈ closure M

/-- A space `X` is *`G_δ`-preserving* (weakly Klebanov) if the closure of every union of
`G_δ`-subsets of `X` is itself a union of `G_δ`-subsets of `X`. -/
abbrev IsGDeltaPreserving (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (𝒢 : Set (Set X)) (x : X), (∀ U ∈ 𝒢, IsGδ U) → x ∈ closure (⋃₀ 𝒢) →
    ∃ P : Set X, IsGδ P ∧ x ∈ P ∧ P ⊆ closure (⋃₀ 𝒢)

/-- The join (coarsest common refinement) of two topologies `t₁` and `t₂` on `X`. -/
abbrev joinTopology {X : Type u} (t₁ t₂ : TopologicalSpace X) : TopologicalSpace X :=
  TopologicalSpace.generateFrom {U : Set X | @IsOpen X t₁ U ∨ @IsOpen X t₂ U}

/-- Left-invariant ultrafilter topology `𝒯_p` on a group `G` (Theorem 2.2.11). -/
abbrev ultrafilterLeftTopology {G : Type u} [Group G] (p : Ultrafilter G) : TopologicalSpace G :=
  TopologicalSpace.generateFrom {V : Set G | ∀ a ∈ V, {x : G | a * x ∈ V} ∈ p}

/-- Right-invariant ultrafilter topology `𝒯'_p` on a group `G` (Theorem 2.2.11). -/
abbrev ultrafilterRightTopology {G : Type u} [Group G] (p : Ultrafilter G) : TopologicalSpace G :=
  TopologicalSpace.generateFrom {V : Set G | ∀ a ∈ V, {x : G | x * a ∈ V} ∈ p}

/-- An ultrafilter `p` on a group `G` is an *idempotent* in `(βG, ·)`. -/
abbrev IsIdempotentUltrafilter {G : Type u} [Group G] (p : Ultrafilter G) : Prop :=
  ∀ A : Set G, A ∈ p ↔ {x : G | {y : G | x * y ∈ A} ∈ p} ∈ p

/-- The conjugate topology `t⁻¹` on a group `G`, induced by inversion. -/
abbrev conjugateTopology {G : Type u} [Group G] (t : TopologicalSpace G) : TopologicalSpace G :=
  TopologicalSpace.induced (fun x : G => x⁻¹) t

/-- A paratopological group `(G, t)` is *2-pseudocompact* (Problem 2.3.G) if every decreasing
sequence of nonempty `t`-open sets has nonempty intersection of `t⁻¹`-closures, and symmetrically
for decreasing sequences of nonempty `t⁻¹`-open sets and `t`-closures. -/
abbrev IsTwoPseudocompact (G : Type u) [Group G] [t : TopologicalSpace G] : Prop :=
  (∀ U : ℕ → Set G, Antitone U → (∀ n, @IsOpen G t (U n) ∧ (U n).Nonempty) →
    (⋂ n, @closure G (conjugateTopology t) (U n)).Nonempty) ∧
  (∀ V : ℕ → Set G, Antitone V →
    (∀ n, @IsOpen G (conjugateTopology t) (V n) ∧ (V n).Nonempty) →
    (⋂ n, @closure G t (V n)).Nonempty)

/-- A paratopological group `G` is *topologically periodic* if every element `x : G` belongs to
the closure of `{x^n | 2 ≤ n}`. -/
abbrev IsTopologicallyPeriodic (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ (x : G) (U : Set G), IsOpen U → x ∈ U → ∃ n : ℕ, 2 ≤ n ∧ x ^ n ∈ U

/-- A group `G` with a topology is *left precompact* if every open neighborhood of `1` covers `G`
by finitely many left translates (applicable to paratopological groups). -/
abbrev IsLeftPrecompactGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ F : Finset G, ⋃ g ∈ F, (fun x => g * x) '' U = univ

/-- A Tychonoff semitopological group `G` is *locally pseudocompact* if `1` has a pseudocompact
neighborhood. -/
abbrev IsLocallyPseudocompact (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  T35Space G ∧ ∃ U : Set G, U ∈ 𝓝 (1 : G) ∧ PseudocompactSpace U

/-- A *cancellative topological semigroup* is a semigroup with jointly continuous multiplication
satisfying both left and right cancellation. -/
abbrev IsCancellativeTopSemigroup (S : Type u) [Semigroup S] [TopologicalSpace S] : Prop :=
  Continuous (fun p : S × S => p.1 * p.2) ∧
    (∀ a b c : S, a * b = a * c → b = c) ∧
    (∀ a b c : S, b * a = c * a → b = c)

/-- A space `X` is *strongly paracompact* if every open cover admits a star-finite open
refinement. -/
abbrev IsStronglyParacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ V ∈ 𝒱, {W ∈ 𝒱 | (V ∩ W).Nonempty}.Finite

/-- A Tychonoff space `(X, t)` is *Dieudonné-complete* if it admits a complete uniformity
inducing `t`. -/
abbrev IsDieudonneComplete (X : Type u) [t : TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ u : UniformSpace X, u.toTopologicalSpace = t ∧ @CompleteSpace X u

/-- A Tychonoff space `X` is *Čech-complete* if it is a `G_δ` subset of its Stone--Čech
compactification. -/
abbrev IsCechComplete (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ IsGδ (range (stoneCechUnit : X → StoneCech X))

/-- A continuous homomorphism `f : G →* F` is *locally perfect* if `1` has an open neighborhood
`U` such that `f '' closure U` is closed in `F` and `f|_{closure U}` is a perfect map onto it. -/
abbrev IsLocallyPerfectHom {G F : Type u} [Group G] [TopologicalSpace G]
    [Group F] [TopologicalSpace F] (f : G →* F) : Prop :=
  ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧ IsClosed ((f : G → F) '' closure U) ∧
    IsPerfectMap (fun x : closure U =>
      (⟨f x.val, ⟨x.val, x.property, rfl⟩⟩ : ↥((f : G → F) '' closure U)))

/-- A group `G` with a topology is *left `ω`-narrow* if every open neighborhood of `1` covers `G`
by countably many left translates (applicable to para/semi/quasi-topological groups). -/
abbrev IsLeftOmegaNarrow (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ C : Set G, C.Countable ∧ ⋃ g ∈ C, (fun x => g * x) '' U = univ

/-- A group `G` with a topology is *left `κ`-narrow* if every open neighborhood of `1` covers `G`
by at most `κ` left translates. -/
abbrev IsLeftKappaNarrow (G : Type u) [Group G] [TopologicalSpace G] (κ : Cardinal.{u}) : Prop :=
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ C : Set G, #C ≤ κ ∧ ⋃ g ∈ C, (fun x => g * x) '' U = univ

/-- A subset `A ⊆ G` is *`ω`-narrow in `G`* if every open neighborhood of `1` covers `A` by
countably many left translates and countably many right translates. -/
abbrev IsOmegaNarrowSubset {G : Type u} [Group G] [TopologicalSpace G] (A : Set G) : Prop :=
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    (∃ C : Set G, C.Countable ∧ A ⊆ ⋃ g ∈ C, (fun x => g * x) '' U) ∧
    (∃ D : Set G, D.Countable ∧ A ⊆ ⋃ g ∈ D, (fun x => x * g) '' U)

/-- A topological group `G` is *range-metrizable* if every open neighborhood `U` of `1` contains
`π ⁻¹' V` for some continuous surjection `π : G →* H` onto a metrizable Hausdorff group `H` and
open `V ∋ 1` in `H`. -/
abbrev IsRangeMetrizable (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (V : Set H),
      IsTopologicalGroup H ∧ T2Space H ∧ MetrizableSpace H ∧
      Continuous π ∧ Surjective π ∧ IsOpen V ∧ (1 : H) ∈ V ∧ (π : G → H) ⁻¹' V ⊆ U

/-- A space `X` is *`p`-homogeneous* (Section 3.5) if some subgroup `G` of `Homeo(X)` acts
transitively on `X` and forms a topological group under the pointwise convergence topology. -/
abbrev IsPHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (G : Type u) (_ : Group G) (act : G → X ≃ₜ X),
    Injective act ∧ (∀ g h : G, ∀ x : X, act (g * h) x = act g (act h x)) ∧
    @IsTopologicalGroup G
      (TopologicalSpace.induced (fun g : G => fun x : X => act g x) Pi.topologicalSpace) _ ∧
    ∀ x y : X, ∃ g : G, act g x = y

/-- A space `X` is *`ℵ₀`-monolithic* if the closure of every countable subset has a countable
network. -/
abbrev IsAlephZeroMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, A.Countable → HasCountableNetwork (closure A)

/-- The `Σ`-product of `ι` copies of `X` centered at `e : X`. -/
abbrev SigmaProduct (ι : Type u) (X : Type v) (e : X) : Type (max u v) :=
  {f : ι → X // {i : ι | f i ≠ e}.Countable}

/-- A topological group `G` is *nested* if `1` has a neighborhood base linearly ordered by
inclusion. -/
abbrev IsNestedGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ ∃ ℬ : Set (Set G),
    (∀ U ∈ ℬ, IsOpen U ∧ (1 : G) ∈ U) ∧
    (∀ U : Set G, IsOpen U → (1 : G) ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧
    ∀ U ∈ ℬ, ∀ V ∈ ℬ, U ⊆ V ∨ V ⊆ U

/-- A space `X` is *strongly `σ`-discrete* if it is a countable union of closed discrete
subspaces. -/
abbrev IsStronglySigmaDiscrete (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ D : ℕ → Set X, (∀ n, IsClosed (D n) ∧ IsDiscrete (D n)) ∧ ⋃ n, D n = univ

/-- A (para/semi)topological group `G` is *`ω`-balanced* (`inv(G) ≤ ω`) if every open
neighborhood `U` of `1` admits a countable family `𝒱` of open neighborhoods of `1` such that
every conjugate `x V x⁻¹` lies in `U` for some `V ∈ 𝒱`. -/
abbrev IsOmegaBalancedGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ 𝒱 : Set (Set G), 𝒱.Countable ∧ (∀ V ∈ 𝒱, IsOpen V ∧ (1 : G) ∈ V) ∧
      ∀ x : G, ∃ V ∈ 𝒱, (fun y => x * y * x⁻¹) '' V ⊆ U

/-- The minimal subsemigroup of a group `G` containing a subset `F ⊆ G`. -/
abbrev generatedSubsemigroup {G : Type u} [Group G] (F : Set G) : Set G :=
  ⋂₀ {S : Set G | F ⊆ S ∧ ∀ a ∈ S, ∀ b ∈ S, a * b ∈ S}

/-- A Tychonoff space `X` has *Nagami number at most `κ`* (`Nag(X) ≤ κ`) if at most `κ` closed
subsets of `βX` separate `X` from `βX \ X`. -/
abbrev IsNagamiLe (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  T35Space X ∧ ∃ ℱ : Set (Set (StoneCech X)), #ℱ ≤ κ ∧ (∀ F ∈ ℱ, IsClosed F) ∧
    ∀ (x : X) (y : StoneCech X), y ∉ range (stoneCechUnit : X → StoneCech X) →
      ∃ F ∈ ℱ, stoneCechUnit x ∈ F ∧ y ∉ F

/-- A space `X` has *weak precaliber `(κ, n)`* if every `κ`-indexed family of nonempty open sets
has a `κ`-sized `n`-linked subfamily. -/
abbrev HasWeakPrecaliber (X : Type u) [TopologicalSpace X] (κ : Type v) (n : ℕ) : Prop :=
  ∀ U : κ → Set X, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
    ∃ S : Set κ, #S = #κ ∧
      ∀ F : Finset κ, (∀ i ∈ F, i ∈ S) → F.card ≤ n → (⋂ i ∈ F, U i).Nonempty

/-- The *`o`-tightness* `ot(X)` of a space `X`: least infinite cardinal `κ` such that every
point in the closure of a union of open sets lies in the closure of at most `κ` of them. -/
noncomputable abbrev topOTightness (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | (ℵ₀ : Cardinal.{u}) ≤ κ ∧
    ∀ (𝒰 : Set (Set X)) (x : X), (∀ U ∈ 𝒰, IsOpen U) → x ∈ closure (⋃₀ 𝒰) →
      ∃ 𝒱 ⊆ 𝒰, #𝒱 ≤ κ ∧ x ∈ closure (⋃₀ 𝒱)}

/-- A space `X` has *countable `o`-tightness* (`ot(X) ≤ ℵ₀`). -/
abbrev IsCountablyOTight (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (𝒰 : Set (Set X)) (x : X), (∀ U ∈ 𝒰, IsOpen U) → x ∈ closure (⋃₀ 𝒰) →
    ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ x ∈ closure (⋃₀ 𝒱)

/-- A Tychonoff space `X` is *`κ`-stable* (Arhangel'skii, Section 5.6) if every continuous
Tychonoff image `Y` of `X` that condenses onto a Tychonoff space of weight `≤ κ` has network
weight `≤ κ`. -/
abbrev IsKappaStable (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}) : Prop :=
  T35Space X ∧ ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z]
    (f : X → Y) (i : Y → Z), T35Space Y → T35Space Z → Continuous f → Surjective f →
    Continuous i → Bijective i → topWeight Z ≤ κ → topNetWeight Y ≤ κ

/-- A Tychonoff space `X` is *stable* if it is `κ`-stable for every infinite cardinal `κ`. -/
abbrev IsStableSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∀ κ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ κ → IsKappaStable X κ

/-- A Tychonoff space `X` is an *Arhangel'skii `p`-space* if there is a feathering sequence of
open covers of `X` inside `βX`. -/
abbrev IsArhangelskiiPSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ 𝒰 : ℕ → Set (Set (StoneCech X)),
    (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ range (stoneCechUnit : X → StoneCech X) ⊆ ⋃₀ 𝒰 n) ∧
    ∀ x : X, (⋂ n, starPoint (stoneCechUnit x) (𝒰 n)) ⊆
      range (stoneCechUnit : X → StoneCech X)

/-! ### Chapter 1: Introduction to Topological Groups and Semigroups -/

/-- Open Problem 1.3.2 (Sec. 1.3, p. 26; Type A (ZFC)): do there exist non-isomorphic
Hausdorff Abelian topological groups `G` and `H` such that `G × ℤ` and `H × ℤ` (with `ℤ`
discrete) are topologically isomorphic? -/
def At132AbelianCancellationDiscreteInt : Prop :=
  letI : TopologicalSpace ℤ := ⊥
  ∃ (G H : Type) (_ : AddCommGroup G) (_ : TopologicalSpace G)
    (_ : AddCommGroup H) (_ : TopologicalSpace H),
    IsTopologicalAddGroup G ∧ T2Space G ∧ IsTopologicalAddGroup H ∧ T2Space H ∧
    IsTopAddGroupIso (G × ℤ) (H × ℤ) ∧ ¬ IsTopAddGroupIso G H

/-- Open Problem 1.4.1 (Sec. 1.4, p. 37; Type A (ZFC)): if `G` is a nontrivial
zero-dimensional Hausdorff topological group, must the punctured space `G \ {1}` be homeomorphic
to a topological group? -/
def At141PuncturedZeroDimGroupHomeoGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → Nontrivial G → ZeroDimensionalSpace G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H),
      IsTopologicalGroup H ∧ T2Space H ∧ Nonempty ({x : G // x ≠ 1} ≃ₜ H)

/-- Open Problem 1.4.2 (Sec. 1.4, p. 37; Type A (ZFC)): does every infinite punctured
Hausdorff topological group `G \ {1}` contain an infinite closed separable homogeneous subspace? -/
def At142PuncturedGroupClosedSeparableHomogeneous : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → Infinite G →
    ∃ S : Set {x : G // x ≠ 1}, S.Infinite ∧ IsClosed S ∧
      SeparableSpace S ∧ IsHomogeneousSpace S

/-- Open Problem 1.4.3 (Sec. 1.4, p. 37; Type A (ZFC)): does there exist an infinite
Hausdorff topological group `G` all of whose dense subgroups are connected? -/
def At143InfiniteGroupAllDenseSubgroupsConnected : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ Infinite G ∧
    ∀ H : Subgroup G, Dense (H : Set G) → ConnectedSpace H

/-- Open Problem 1.4.3 (Sec. 1.4, p. 37; Abelian variant; Type A (ZFC)): does there exist
an infinite Hausdorff Abelian topological group `G` whose dense subgroups are all connected? -/
def At143AbelianGroupAllDenseSubgroupsConnected : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ Infinite G ∧
    ∀ H : Subgroup G, Dense (H : Set G) → ConnectedSpace H

/-- Open Problem 1.4.3 (Sec. 1.4, p. 37; Boolean variant; Type A (ZFC)): does there exist
an infinite Hausdorff Boolean topological group `G` whose dense subgroups are all connected? -/
def At143BooleanGroupAllDenseSubgroupsConnected : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ Infinite G ∧ (∀ g : G, g * g = 1) ∧
    ∀ H : Subgroup G, Dense (H : Set G) → ConnectedSpace H

/-- Open Problem 1.4.4 (Sec. 1.4, p. 37; Type A (ZFC)): does there exist an infinite
Hausdorff topological group `G` all of whose closed subgroups are connected? -/
def At144InfiniteGroupAllClosedSubgroupsConnected : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ Infinite G ∧
    ∀ H : Subgroup G, IsClosed (H : Set G) → ConnectedSpace H

/-- Open Problem 1.4.4 (Sec. 1.4, p. 37; Abelian variant; Type A (ZFC)): does there exist
an infinite Hausdorff Abelian topological group `G` whose closed subgroups are all connected? -/
def At144AbelianGroupAllClosedSubgroupsConnected : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ Infinite G ∧
    ∀ H : Subgroup G, IsClosed (H : Set G) → ConnectedSpace H

/-- Open Problem 1.6.1 (Sec. 1.6, p. 61; Fréchet-Urysohn case; Type A (ZFC)): must the join
of two Fréchet-Urysohn Hausdorff topological group topologies on a group `G` be Fréchet-Urysohn? -/
def At161JoinFrechetGroupTopologiesFrechet : Prop :=
  ∀ (G : Type) [Group G] (t₁ t₂ : TopologicalSpace G),
    @IsTopologicalGroup G t₁ _ → @T2Space G t₁ → @FrechetUrysohnSpace G t₁ →
    @IsTopologicalGroup G t₂ _ → @T2Space G t₂ → @FrechetUrysohnSpace G t₂ →
    @FrechetUrysohnSpace G (joinTopology t₁ t₂)

/-- Open Problem 1.6.1 (Sec. 1.6, p. 61; sequential case; Type A (ZFC)): must the join of
two sequential Hausdorff topological group topologies on a group `G` be sequential? -/
def At161JoinSequentialGroupTopologiesSequential : Prop :=
  ∀ (G : Type) [Group G] (t₁ t₂ : TopologicalSpace G),
    @IsTopologicalGroup G t₁ _ → @T2Space G t₁ → @SequentialSpace G t₁ →
    @IsTopologicalGroup G t₂ _ → @T2Space G t₂ → @SequentialSpace G t₂ →
    @SequentialSpace G (joinTopology t₁ t₂)

/-- Open Problem 1.6.1 (Sec. 1.6, p. 61; countable tightness case; Type A (ZFC)): must the
join of two countably tight Hausdorff group topologies on `G` have countable tightness? -/
def At161JoinCountablyTightGroupTopologiesCountablyTight : Prop :=
  ∀ (G : Type) [Group G] (t₁ t₂ : TopologicalSpace G),
    @IsTopologicalGroup G t₁ _ → @T2Space G t₁ → @CountablyTightSpace G t₁ →
    @IsTopologicalGroup G t₂ _ → @T2Space G t₂ → @CountablyTightSpace G t₂ →
    @CountablyTightSpace G (joinTopology t₁ t₂)

/-- Open Problem 1.6.2 (Sec. 1.6, p. 61; `G_δ`-tightness; Type A (ZFC)): does the product
of two Hausdorff topological groups of countable `G_δ`-tightness have countable `G_δ`-tightness? -/
def At162ProductGDeltaTightGroupsGDeltaTight : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsGDeltaTight G →
    IsTopologicalGroup H → T2Space H → IsGDeltaTight H →
    IsGDeltaTight (G × H)

/-- Open Problem 1.6.2 (Sec. 1.6, p. 61; `δ`-tightness; Type A (ZFC)): does the product of
two Hausdorff topological groups of countable `δ`-tightness have countable `δ`-tightness? -/
def At162ProductDeltaTightGroupsDeltaTight : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsDeltaTight G →
    IsTopologicalGroup H → T2Space H → IsDeltaTight H →
    IsDeltaTight (G × H)

/-- Open Problem 1.6.2 (Sec. 1.6, p. 61; countable pseudocharacter case; Type A (ZFC)): if
two Hausdorff topological groups of countable `G_δ`-tightness also have countable
pseudocharacter, must their product have countable `G_δ`-tightness? -/
def At162ProductGDeltaTightCountablePseudocharGroups : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsGDeltaTight G →
    topPseudocharacter G ≤ (ℵ₀ : Cardinal.{0}) →
    IsTopologicalGroup H → T2Space H → IsGDeltaTight H →
    topPseudocharacter H ≤ (ℵ₀ : Cardinal.{0}) →
    IsGDeltaTight (G × H)

/-- Open Problem 1.6.3 (Sec. 1.6, p. 61; binary product; Type A (ZFC)): is the product of
two `G_δ`-preserving Hausdorff topological groups `G_δ`-preserving? -/
def At163BinaryProductGDeltaPreservingGroups : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsGDeltaPreserving G →
    IsTopologicalGroup H → T2Space H → IsGDeltaPreserving H →
    IsGDeltaPreserving (G × H)

/-- Open Problem 1.6.3 (Sec. 1.6, p. 61; countable product; Type A (ZFC)): is the countable
product of `G_δ`-preserving Hausdorff topological groups `G_δ`-preserving? -/
def At163CountableProductGDeltaPreservingGroups : Prop :=
  ∀ (G : ℕ → Type) [∀ n, Group (G n)] [∀ n, TopologicalSpace (G n)],
    (∀ n, IsTopologicalGroup (G n) ∧ T2Space (G n) ∧ IsGDeltaPreserving (G n)) →
    IsGDeltaPreserving (∀ n, G n)

/-- Open Problem 1.6.4 (Sec. 1.6, p. 61; Type A (ZFC)): must a continuous open homomorphic
image of a `G_δ`-preserving Hausdorff topological group be `G_δ`-preserving? -/
def At164OpenHomImageGDeltaPreservingGroup : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H]
    (π : G →* H), IsTopologicalGroup G → T2Space G → IsGDeltaPreserving G →
    IsTopologicalGroup H → T2Space H → Continuous π → IsOpenMap π → Surjective π →
    IsGDeltaPreserving H

/-- Open Problem 1.9.1 (Sec. 1.9, p. 87; Type A (ZFC)): does every normal `T₁` space embed
as a closed subspace of a normal Hausdorff topological group? -/
def At191NormalSpaceClosedInNormalGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ NormalSpace G ∧ IsClosedEmbedding e

/-- Open Problem 1.9.2 (Sec. 1.9, p. 87; normal case; Type A (ZFC)): can the Sorgenfrey
line be embedded as a closed subspace of a normal Hausdorff topological group? -/
def At192SorgenfreyLineClosedInNormalGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : TopologyByExample.SorgenfreyLine → G),
    IsTopologicalGroup G ∧ T2Space G ∧ NormalSpace G ∧ IsClosedEmbedding e

/-- Open Problem 1.9.3 (Sec. 1.9, p. 87; Type A (ZFC)): does every paracompact Hausdorff
space embed as a closed subspace of a paracompact Hausdorff topological group? -/
def At193ParacompactSpaceClosedInParacompactGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X → ParacompactSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ ParacompactSpace G ∧ IsClosedEmbedding e

/-! ### Chapter 2: Right Topological, Semitopological, and Paratopological Groups -/

/-- Open Problem 2.2.1 (Sec. 2.2, p. 109; Type A (ZFC)): can the ultrafilter topology `𝒯_p`
of Theorem 2.2.11 on an infinite group `G` be Hausdorff when `p ∈ βG \ G` is not an idempotent? -/
def At221NonIdempotentUltrafilterTopologyHausdorff : Prop :=
  ∃ (G : Type) (_ : Group G) (p : Ultrafilter G),
    Infinite G ∧ (∀ g : G, p ≠ pure g) ∧ ¬ IsIdempotentUltrafilter p ∧
    @T2Space G (ultrafilterLeftTopology p)

/-- Open Problem 2.2.2 (Sec. 2.2, p. 109; Hausdorff case; Type A (ZFC)): is every
extremally disconnected Hausdorff paratopological group a topological group? -/
def At222ExtremallyDisconnectedHausdorffParaIsGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → ExtremallyDisconnected G → IsTopologicalGroup G

/-- Open Problem 2.2.2 (Sec. 2.2, p. 109; regular case; Type A (ZFC)): is every extremally
disconnected regular `T₁` paratopological group a topological group? -/
def At222ExtremallyDisconnectedRegularParaIsGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    ExtremallyDisconnected G → IsTopologicalGroup G

/-- Open Problem 2.2.3 (Sec. 2.2, p. 109; `𝒯_p` case; Type A (ZFC)): for every infinite
group `G`, can a free idempotent `p ∈ βG \ G` be chosen making `(G, 𝒯_p)` a Hausdorff
topological group? -/
def At223IdempotentLeftUltrafilterTopologyIsGroup : Prop :=
  ∀ (G : Type) [Group G], Infinite G →
    ∃ p : Ultrafilter G, (∀ g : G, p ≠ pure g) ∧ IsIdempotentUltrafilter p ∧
      @IsTopologicalGroup G (ultrafilterLeftTopology p) _ ∧
      @T2Space G (ultrafilterLeftTopology p)

/-- Open Problem 2.2.3 (Sec. 2.2, p. 109; `𝒯'_p` case; Type A (ZFC)): for every infinite
group `G`, can a free idempotent `p ∈ βG \ G` be chosen making `(G, 𝒯'_p)` a Hausdorff
topological group? -/
def At223IdempotentRightUltrafilterTopologyIsGroup : Prop :=
  ∀ (G : Type) [Group G], Infinite G →
    ∃ p : Ultrafilter G, (∀ g : G, p ≠ pure g) ∧ IsIdempotentUltrafilter p ∧
      @IsTopologicalGroup G (ultrafilterRightTopology p) _ ∧
      @T2Space G (ultrafilterRightTopology p)

/-- Open Problem 2.3.1 (Sec. 2.3, p. 120; Type A (ZFC)): does every `σ`-compact Hausdorff
paratopological group admit a continuous isomorphism onto a Hausdorff topological group? -/
def At231SigmaCompactParaGroupContinuousIsoToGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → SigmaCompactSpace G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (f : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ Continuous f ∧ Bijective f

/-- Open Problem 2.3.2 (Alas--Sanchis, Sec. 2.3, p. 120; Type A (ZFC)): is every
2-pseudocompact `T₁` paratopological group of countable pseudocharacter a topological group? -/
def At232TwoPseudocompactT1ParaCountablePseudocharIsGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T1Space G → IsTwoPseudocompact G →
    topPseudocharacter G ≤ (ℵ₀ : Cardinal.{0}) → IsTopologicalGroup G

/-- Open Problem 2.4.1 (Sec. 2.4, p. 128; part 1; Type A (ZFC)): does there exist in ZFC a
Hausdorff countably compact paratopological group that fails to be a topological group? -/
def At241ZfcHausdorffCountablyCompactParaNotGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsParatopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧ ¬ IsTopologicalGroup G

/-- Open Problem 2.4.1 (Sec. 2.4, p. 128; part 2; Type A (ZFC)): must every Hausdorff
countably compact paratopological group be topologically periodic? -/
def At241HausdorffCountablyCompactParaTopologicallyPeriodic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → CountablyCompactSpace G → IsTopologicallyPeriodic G

/-- Open Problem 2.4.2 (Guran, Sec. 2.4, p. 128; Hausdorff case; Type A (ZFC)): does every
Hausdorff paratopological group admit a continuous isomorphism onto a Hausdorff group? -/
def At242GuranHausdorffParaContinuousIsoToGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (f : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ Continuous f ∧ Bijective f

/-- Open Problem 2.4.2 (Guran, Sec. 2.4, p. 128; regular/Tychonoff case; Type A (ZFC)): does
every regular `T₁` paratopological group admit a continuous isomorphism onto a Hausdorff
topological group? -/
def At242GuranRegularParaContinuousIsoToGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (f : G →* H),
      IsTopologicalGroup H ∧ T2Space H ∧ Continuous f ∧ Bijective f

/-- Open Problem 2.4.3 (Guran, Sec. 2.4, p. 128; Type A (ZFC)): is every Hausdorff
countably compact paratopological group left precompact? -/
def At243GuranHausdorffCountablyCompactParaPrecompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → CountablyCompactSpace G → IsLeftPrecompactGroup G

/-- Open Problem 2.4.4 (Sec. 2.4, p. 128; Type A (ZFC)): does there exist in ZFC a
Hausdorff countably compact paratopological group `G` such that `G × G` is not countably
compact? -/
def At244HausdorffCountablyCompactParaNonCountablyCompactSquare : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsParatopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧
    ¬ CountablyCompactSpace (G × G)

/-- Open Problem 2.4.5 (Sec. 2.4, p. 128; Type A (ZFC)): is every locally pseudocompact
paratopological group a topological group? -/
def At245LocallyPseudocompactParaIsGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → IsLocallyPseudocompact G → IsTopologicalGroup G

/-- Open Problem 2.4.6 (Sec. 2.4, p. 128; Type A (ZFC)): does there exist a pseudocompact
Tychonoff semitopological group `G` such that `G × G` is not locally pseudocompact? -/
def At246PseudocompactSemiGroupNonLocallyPseudocompactSquare : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsSemitopologicalGroup G ∧ T35Space G ∧ PseudocompactSpace G ∧
    ¬ IsLocallyPseudocompact (G × G)

/-- Open Problem 2.5.2 (Sec. 2.5, p. 131; Type A (ZFC)): must every regular `T₁` countably
compact cancellative topological semigroup have countable cellularity? -/
def At252RegularCountablyCompactCancelSemigroupCcc : Prop :=
  ∀ (S : Type) [Semigroup S] [TopologicalSpace S],
    IsCancellativeTopSemigroup S → RegularSpace S → T1Space S → CountablyCompactSpace S →
    topCellularity S ≤ (ℵ₀ : Cardinal.{0})

/-- Open Problem 2.5.3 (Sec. 2.5, p. 131; Type A (ZFC)): does there exist in ZFC a regular
`T₁` countably compact cancellative topological semigroup `S` whose square is not countably
compact? -/
def At253ZfcRegularCountablyCompactCancelSemigroupNonCcSquare : Prop :=
  ∃ (S : Type) (_ : Semigroup S) (_ : TopologicalSpace S),
    IsCancellativeTopSemigroup S ∧ RegularSpace S ∧ T1Space S ∧
    CountablyCompactSpace S ∧ ¬ CountablyCompactSpace (S × S)

/-! ### Chapter 3: Basic Constructions, Metrization, Narrowness, and Completions -/

/-- Open Problem 3.2.1 (Sec. 3.2, p. 151; Type A (ZFC)): is every locally strongly
paracompact Hausdorff topological group strongly paracompact? -/
def At321LocallyStronglyParacompactGroupStronglyParacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ IsStronglyParacompact (closure U)) →
    IsStronglyParacompact G

/-- Open Problem 3.2.2 (Sec. 3.2, p. 151; Type A (ZFC)): is every locally
Dieudonné-complete Hausdorff topological group Dieudonné-complete? -/
def At322LocallyDieudonneCompleteGroupDieudonneComplete : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ IsDieudonneComplete (closure U)) →
    IsDieudonneComplete G

/-- Open Problem 3.2.3 (Sec. 3.2, p. 151; paratopological case; Type A (ZFC)): is every
locally paracompact Hausdorff paratopological group paracompact? -/
def At323LocallyParacompactParaGroupParacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ ParacompactSpace (closure U)) →
    ParacompactSpace G

/-- Open Problem 3.2.3 (Sec. 3.2, p. 151; quasitopological case; Type A (ZFC)): is every
locally paracompact Hausdorff quasitopological group paracompact? -/
def At323LocallyParacompactQuasiGroupParacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsQuasitopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ ParacompactSpace (closure U)) →
    ParacompactSpace G

/-- Open Problem 3.2.4 (Sec. 3.2, p. 151; paratopological case; Type A (ZFC)): is every
locally normal Hausdorff paratopological group normal? -/
def At324LocallyNormalParaGroupNormal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ NormalSpace (closure U)) →
    NormalSpace G

/-- Open Problem 3.2.4 (Sec. 3.2, p. 151; quasitopological case; Type A (ZFC)): is every
locally normal Hausdorff quasitopological group normal? -/
def At324LocallyNormalQuasiGroupNormal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsQuasitopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ NormalSpace (closure U)) →
    NormalSpace G

/-- Open Problem 3.2.5 (Sec. 3.2, p. 151; paratopological metacompact case; Type A (ZFC)):
is every locally metacompact Hausdorff paratopological group metacompact? -/
def At325LocallyMetacompactParaGroupMetacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ MetacompactSpace (closure U)) →
    MetacompactSpace G

/-- Open Problem 3.2.5 (Sec. 3.2, p. 151; quasitopological metacompact case; Type A (ZFC)):
is every locally metacompact Hausdorff quasitopological group metacompact? -/
def At325LocallyMetacompactQuasiGroupMetacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsQuasitopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ MetacompactSpace (closure U)) →
    MetacompactSpace G

/-- Open Problem 3.2.5 (Sec. 3.2, p. 151; paratopological subparacompact case;
Type A (ZFC)): is every locally subparacompact Hausdorff paratopological group subparacompact? -/
def At325LocallySubparacompactParaGroupSubparacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ IsSubparacompact (closure U)) →
    IsSubparacompact G

/-- Open Problem 3.2.5 (Sec. 3.2, p. 151; quasitopological subparacompact case;
Type A (ZFC)): is every locally subparacompact Hausdorff quasitopological group subparacompact? -/
def At325LocallySubparacompactQuasiGroupSubparacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsQuasitopologicalGroup G → T2Space G →
    (∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ IsSubparacompact (closure U)) →
    IsSubparacompact G

/-- Open Problem 3.2.6 (Sec. 3.2, p. 151; Type A (ZFC)): must an open continuous surjective
homomorphism of Hausdorff paratopological groups with locally compact kernel be locally perfect? -/
def At326OpenHomParaLocallyCompactKernelLocallyPerfect : Prop :=
  ∀ (G F : Type) [Group G] [TopologicalSpace G] [Group F] [TopologicalSpace F] (f : G →* F),
    IsParatopologicalGroup G → T2Space G → IsParatopologicalGroup F → T2Space F →
    Continuous f → IsOpenMap f → Surjective f → LocallyCompactSpace ((f : G → F) ⁻¹' {(1 : F)}) →
    IsLocallyPerfectHom f

/-- Open Problem 3.2.7 (Sec. 3.2, p. 151; Type A (ZFC)): if a Hausdorff paratopological
group `G` admits an open continuous surjection with locally compact fibers onto a paracompact
Hausdorff paratopological group `F`, must `G` be locally paracompact? -/
def At327OpenHomParaOntoParacompactLocallyCompactFibers : Prop :=
  ∀ (G F : Type) [Group G] [TopologicalSpace G] [Group F] [TopologicalSpace F] (f : G →* F),
    IsParatopologicalGroup G → T2Space G → IsParatopologicalGroup F → T2Space F →
    ParacompactSpace F → Continuous f → IsOpenMap f → Surjective f →
    (∀ y : F, LocallyCompactSpace ((f : G → F) ⁻¹' {y})) →
    ∀ x : G, ∃ U : Set G, IsOpen U ∧ x ∈ U ∧ ParacompactSpace (closure U)

/-- Open Problem 3.3.1 (Sec. 3.3, p. 161; regular case; Type A (ZFC)): is every regular `T₁`
paratopological group in which every singleton is a `G_δ`-set submetrizable? -/
def At331RegularParaGDeltaPointsSubmetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    (∀ x : G, IsGδ ({x} : Set G)) → SubmetrizableSpace G

/-- Open Problem 3.3.2 (Sec. 3.3, p. 161; Type A (ZFC)): must an open continuous
homomorphic image of a metrizable paratopological group onto a Hausdorff paratopological group
be metrizable? -/
def At332OpenHomImageMetrizableParaMetrizable : Prop :=
  ∀ (G F : Type) [Group G] [TopologicalSpace G] [Group F] [TopologicalSpace F] (f : G →* F),
    IsParatopologicalGroup G → MetrizableSpace G →
    IsParatopologicalGroup F → T2Space F →
    Continuous f → IsOpenMap f → Surjective f → MetrizableSpace F

/-- Open Problem 3.3.3 (Sec. 3.3, p. 161; Type A (ZFC)): can the additive Sorgenfrey line
be represented as an open continuous homomorphic image of a metrizable paratopological group? -/
def At333SorgenfreyLineOpenHomImageMetrizablePara : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (f : G → TopologyByExample.SorgenfreyLine),
    IsParatopologicalGroup G ∧ MetrizableSpace G ∧
    (∀ x y : G, f (x * y) = f x + f y) ∧ Continuous f ∧ IsOpenMap f ∧ Surjective f

/-- Open Problem 3.3.4 (Sec. 3.3, p. 161; Type A (ZFC)): if every compact subspace of a
Hausdorff paratopological group `G` is first-countable, must every compact subspace of `G` be
metrizable? -/
def At334ParaFirstCountableCompactSubspacesMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G →
    (∀ K : Set G, IsCompact K → FirstCountableTopology K) →
    ∀ K : Set G, IsCompact K → MetrizableSpace K

/-- Open Problem 3.3.5 (Sec. 3.3, p. 161; Type A (ZFC)): if every compact subspace of a
Hausdorff quasitopological group `G` is first-countable, must every compact subspace of `G` be
metrizable? -/
def At335QuasiFirstCountableCompactSubspacesMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsQuasitopologicalGroup G → T2Space G →
    (∀ K : Set G, IsCompact K → FirstCountableTopology K) →
    ∀ K : Set G, IsCompact K → MetrizableSpace K

/-- Open Problem 3.3.6 (Sec. 3.3, p. 161; compact case; Type A (ZFC)): if a Hausdorff
topological group `G` is algebraically generated by two metrizable subgroups, must every
compact subspace of `G` be metrizable? -/
def At336GroupGeneratedByTwoMetrizableSubgroupsCompactMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H₁ H₂ : Subgroup G),
    IsTopologicalGroup G → T2Space G → MetrizableSpace H₁ → MetrizableSpace H₂ →
    (∀ K : Subgroup G, (H₁ : Set G) ⊆ (K : Set G) → (H₂ : Set G) ⊆ (K : Set G) →
      ∀ g : G, g ∈ K) →
    ∀ K : Set G, IsCompact K → MetrizableSpace K

/-- Open Problem 3.3.6 (Sec. 3.3, p. 161; countably compact case; Type A (ZFC)): if a
Hausdorff topological group `G` is algebraically generated by two metrizable subgroups, must
every countably compact subspace of `G` be metrizable? -/
def At336GroupGeneratedByTwoMetrizableSubgroupsCountablyCompactMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H₁ H₂ : Subgroup G),
    IsTopologicalGroup G → T2Space G → MetrizableSpace H₁ → MetrizableSpace H₂ →
    (∀ K : Subgroup G, (H₁ : Set G) ⊆ (K : Set G) → (H₂ : Set G) ⊆ (K : Set G) →
      ∀ g : G, g ∈ K) →
    ∀ K : Set G, CountablyCompactSpace K → MetrizableSpace K

/-- Open Problem 3.3.7 (Sec. 3.3, p. 161; general case; Type A (ZFC)): if a Hausdorff
topological group `G` is algebraically generated by two metrizable subgroups, must `G` be
subparacompact? -/
def At337GroupGeneratedByTwoMetrizableSubgroupsSubparacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H₁ H₂ : Subgroup G),
    IsTopologicalGroup G → T2Space G → MetrizableSpace H₁ → MetrizableSpace H₂ →
    (∀ K : Subgroup G, (H₁ : Set G) ⊆ (K : Set G) → (H₂ : Set G) ⊆ (K : Set G) →
      ∀ g : G, g ∈ K) → IsSubparacompact G

/-- Open Problem 3.3.7 (Sec. 3.3, p. 161; Abelian case; Type A (ZFC)): if a Hausdorff
Abelian topological group `G` is algebraically generated by two metrizable subgroups, must `G`
be subparacompact? -/
def At337AbelianGroupGeneratedByTwoMetrizableSubgroupsSubparacompact : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G] (H₁ H₂ : Subgroup G),
    IsTopologicalGroup G → T2Space G → MetrizableSpace H₁ → MetrizableSpace H₂ →
    (∀ K : Subgroup G, (H₁ : Set G) ⊆ (K : Set G) → (H₂ : Set G) ⊆ (K : Set G) →
      ∀ g : G, g ∈ K) → IsSubparacompact G

/-- Open Problem 3.3.8 (Sec. 3.3, p. 161; Type A (ZFC)): if `f : G →* F` is an open
continuous surjective homomorphism of a Hausdorff paratopological group `G` onto a metrizable
paratopological group `F` with metrizable kernel, must `G` be metrizable? -/
def At338OpenHomParaMetrizableKernelAndRangeMetrizable : Prop :=
  ∀ (G F : Type) [Group G] [TopologicalSpace G] [Group F] [TopologicalSpace F] (f : G →* F),
    IsParatopologicalGroup G → T2Space G → IsParatopologicalGroup F → MetrizableSpace F →
    Continuous f → IsOpenMap f → Surjective f → MetrizableSpace ((f : G → F) ⁻¹' {(1 : F)}) →
    MetrizableSpace G

/-- Open Problem 3.3.10 (Sec. 3.3, p. 161; Type A (ZFC)): does there exist an uncountable
index type `I` such that the power `S^I` of the Sorgenfrey line is homeomorphic to a
topological group? -/
def At3310UncountablePowerSorgenfreyHomeoGroup : Prop :=
  ∃ (I : Type) (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    (ℵ₀ : Cardinal.{0}) < #I ∧ IsTopologicalGroup G ∧ T2Space G ∧
    Nonempty ((I → TopologyByExample.SorgenfreyLine) ≃ₜ G)

/-- Open Problem 3.4.1 (Sec. 3.4, p. 173; Hausdorff case; Type A (ZFC)): is every
first-countable `ω`-narrow Hausdorff paratopological group separable? -/
def At341FirstCountableOmegaNarrowHausdorffParaSeparable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → FirstCountableTopology G →
    IsLeftOmegaNarrow G → SeparableSpace G

/-- Open Problem 3.4.1 (Sec. 3.4, p. 173; regular/Tychonoff case; Type A (ZFC)): is every
first-countable `ω`-narrow regular `T₁` paratopological group separable? -/
def At341FirstCountableOmegaNarrowRegularParaSeparable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    FirstCountableTopology G → IsLeftOmegaNarrow G → SeparableSpace G

/-- Open Problem 3.4.2 (Sec. 3.4, p. 173; Type A (ZFC)): does every first-countable
`ω`-narrow Hausdorff paratopological group have countable cellularity? -/
def At342FirstCountableOmegaNarrowParaCcc : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → FirstCountableTopology G →
    IsLeftOmegaNarrow G → topCellularity G ≤ (ℵ₀ : Cardinal.{0})

/-- Open Problem 3.4.3 (Sec. 3.4, p. 173; regular target; Type A (ZFC)): does every regular
`T₁` `ω`-narrow first-countable paratopological group admit a continuous isomorphism onto a
regular `T₁` second-countable paratopological group? -/
def At343RegularOmegaNarrowFirstCountableParaIsoRegularSecondCountable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    FirstCountableTopology G → IsOmegaNarrowSubset (univ : Set G) →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (f : G →* H),
      IsParatopologicalGroup H ∧ RegularSpace H ∧ T1Space H ∧
      SecondCountableTopology H ∧ Continuous f ∧ Bijective f

/-- Open Problem 3.4.3 (Sec. 3.4, p. 173; Hausdorff target; Type A (ZFC)): does every
regular `T₁` `ω`-narrow first-countable paratopological group admit a continuous isomorphism
onto a Hausdorff second-countable paratopological group? -/
def At343RegularOmegaNarrowFirstCountableParaIsoHausdorffSecondCountable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    FirstCountableTopology G → IsOmegaNarrowSubset (univ : Set G) →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (f : G →* H),
      IsParatopologicalGroup H ∧ T2Space H ∧ SecondCountableTopology H ∧
      Continuous f ∧ Bijective f

/-- Open Problem 3.4.5 (Sec. 3.4, p. 173; range-metrizable case; Type A (ZFC)): is every
Hausdorff topological group homeomorphic to a range-metrizable Hausdorff topological group? -/
def At345EveryGroupHomeoRangeMetrizableGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H),
      IsRangeMetrizable H ∧ T2Space H ∧ Nonempty (G ≃ₜ H)

/-- Open Problem 3.4.5 (Sec. 3.4, p. 173; balanced case; Type A (ZFC)): is every Hausdorff
topological group homeomorphic to a balanced Hausdorff topological group? -/
def At345EveryGroupHomeoBalancedGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H),
      IsTopologicalGroup H ∧ T2Space H ∧ IsBalancedGroup H ∧ Nonempty (G ≃ₜ H)

/-- Open Problem 3.4.6 (Sec. 3.4, p. 173; Type A (ZFC)): is every connected Hausdorff
topological group homeomorphic to an `ω`-narrow Hausdorff topological group? -/
def At346ConnectedGroupHomeoOmegaNarrowGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → ConnectedSpace G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H),
      IsOmegaNarrowGroup H ∧ T2Space H ∧ Nonempty (G ≃ₜ H)

/-- Open Problem 3.5.3 (Sec. 3.5, p. 181; Type A (ZFC)): does every compact Hausdorff
`p`-homogeneous space have cellularity at most `2^ω`? -/
def At353CompactPHomogeneousCellularityLeContinuum : Prop :=
  ∀ (F : Type) [TopologicalSpace F],
    CompactSpace F → T2Space F → IsPHomogeneous F →
    topCellularity F ≤ Cardinal.continuum.{0}

/-- Open Problem 3.6.1 (Sec. 3.6, p. 193; general case; Type A (ZFC)): is every
Raĭkov-complete Fréchet-Urysohn Hausdorff topological group metrizable? -/
def At361RaikovCompleteFrechetGroupMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsRaikovCompleteGroup G → FrechetUrysohnSpace G → MetrizableSpace G

/-- Open Problem 3.6.1 (Sec. 3.6, p. 193; countable case; Type A (ZFC)): is every countable
Raĭkov-complete Fréchet-Urysohn Hausdorff topological group metrizable? -/
def At361CountableRaikovCompleteFrechetGroupMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    Countable G → IsRaikovCompleteGroup G → FrechetUrysohnSpace G → MetrizableSpace G

/-- Open Problem 3.6.2 (Sec. 3.6, p. 193; Type A (ZFC)): does there exist in ZFC a
Raĭkov-complete `ω`-narrow Hausdorff topological group admitting a discrete family of `2^ω`
nonempty open subsets? -/
def At362ZfcRaikovCompleteOmegaNarrowDiscreteOpenContinuum : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsRaikovCompleteGroup G ∧ IsOmegaNarrowGroup G ∧
    ∃ (ι : Type) (U : ι → Set G), #ι = Cardinal.continuum.{0} ∧
      (∀ i, IsOpen (U i) ∧ (U i).Nonempty) ∧ IsDiscreteFamily U

/-- Open Problem 3.6.3 (Sec. 3.6, p. 193; Type A (ZFC)): if two Hausdorff topological
groups `G` and `H` are homeomorphic and `G` is Raĭkov-complete, must `H` be Raĭkov-complete? -/
def At363RaikovCompletePreservedByHomeoGroups : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsRaikovCompleteGroup G → IsTopologicalGroup H → T2Space H →
    Nonempty (G ≃ₜ H) → IsRaikovCompleteGroup H

/-- Open Problem 3.6.4 (Sec. 3.6, p. 193; Type A (ZFC)): if `X` is a Tychonoff space such
that `C_p(X)` is homeomorphic to a Raĭkov-complete Hausdorff topological group, must `X` be
discrete? -/
def At364CpHomeoRaikovCompleteGroupImpliesDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsRaikovCompleteGroup G ∧ Nonempty (CpSpace X ≃ₜ G)) →
    DiscreteTopology X

/-- Open Problem 3.6.5 (Sec. 3.6, p. 193; regular case; Type A (ZFC)): must the additive
Sorgenfrey line be closed in every regular `T₁` paratopological group containing it as a
paratopological subgroup? -/
def At365SorgenfreyLineClosedInRegularParaGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (e : TopologyByExample.SorgenfreyLine → G),
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    IsEmbedding e → (∀ x y : TopologyByExample.SorgenfreyLine, e (x + y) = e x * e y) →
    IsClosed (range e)

/-- Open Problem 3.7.1(a) (Sec. 3.7, p. 202; Type A (ZFC)): can a Hausdorff topological
group homeomorphic to `ℝ^I` for some uncountable `I` be precompact? -/
def At371GroupHomeoUncountableRealPowerPrecompact : Prop :=
  ∃ (I : Type) (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    (ℵ₀ : Cardinal.{0}) < #I ∧ IsPrecompactGroup G ∧ T2Space G ∧ Nonempty (G ≃ₜ (I → ℝ))

/-- Open Problem 3.7.1(b) (Sec. 3.7, p. 202; Type A (ZFC)): must every Hausdorff
topological group homeomorphic to `ℝ^I` for an uncountable `I` be Raĭkov-complete? -/
def At371GroupHomeoUncountableRealPowerRaikovComplete : Prop :=
  ∀ (I : Type) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) < #I → IsTopologicalGroup G → T2Space G →
    Nonempty (G ≃ₜ (I → ℝ)) → IsRaikovCompleteGroup G

/-- Open Problem 3.7.2 (Sec. 3.7, p. 202; Type A (ZFC)): if a precompact Hausdorff
topological group `G` is homeomorphic to a Raĭkov-complete Hausdorff topological group, must `G`
be compact? -/
def At372PrecompactGroupHomeoRaikovCompleteIsCompact : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsPrecompactGroup G → T2Space G → IsRaikovCompleteGroup H →
    Nonempty (G ≃ₜ H) → CompactSpace G

/-- Open Problem 3.7.3 (Sec. 3.7, p. 202; Type A (ZFC)): does every infinite left
precompact Hausdorff paratopological group contain a countable non-closed subset? -/
def At373InfinitePrecompactParaCountableNonClosedSubset : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → Infinite G → IsLeftPrecompactGroup G →
    ∃ C : Set G, C.Countable ∧ ¬ IsClosed C

/-- Open Problem 3.7.4 (Sec. 3.7, p. 202; `ℤ^τ` case; Type A (ZFC)): if a Hausdorff
paratopological group `G` is homeomorphic to `ℤ^I` (`ℤ` discrete) for uncountable `I`, must `G`
be a topological group? -/
def At374ParaHomeoUncountableIntPowerIsGroup : Prop :=
  letI : TopologicalSpace ℤ := ⊥
  ∀ (I : Type) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) < #I → IsParatopologicalGroup G → T2Space G →
    Nonempty (G ≃ₜ (I → ℤ)) → IsTopologicalGroup G

/-- Open Problem 3.7.4 (Sec. 3.7, p. 202; `ℝ^τ` case; Type A (ZFC)): if a Hausdorff
paratopological group `G` is homeomorphic to `ℝ^I` for uncountable `I`, must `G` be a
topological group? -/
def At374ParaHomeoUncountableRealPowerIsGroup : Prop :=
  ∀ (I : Type) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) < #I → IsParatopologicalGroup G → T2Space G →
    Nonempty (G ≃ₜ (I → ℝ)) → IsTopologicalGroup G

/-! ### Chapter 4: Compact, Countably Compact, Feathered, P-, and ED Groups -/

/-- Open Problem 4.1.1 (Sec. 4.1, p. 225; Type A (ZFC)): does every compact Hausdorff
topological group contain a dense subspace of countable tightness? -/
def At411CompactGroupDenseCountablyTightSubspace : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G →
    ∃ X : Set G, Dense X ∧ CountablyTightSpace X

/-- Open Problem 4.1.2 (Sec. 4.1, p. 225; Type A (ZFC)): does every compact Hausdorff
topological group contain a dense sequential subspace? -/
def At412CompactGroupDenseSequentialSubspace : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G →
    ∃ X : Set G, Dense X ∧ SequentialSpace X

/-- Open Problem 4.1.3 (Sec. 4.1, p. 225; Type A (ZFC)): does every compact Hausdorff
topological group contain a dense countably compact `ℵ₀`-monolithic subspace of countable
tightness? -/
def At413CompactGroupDenseCountablyCompactMonolithicTightSubspace : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G →
    ∃ X : Set G, Dense X ∧ CountablyCompactSpace X ∧
      IsAlephZeroMonolithic X ∧ CountablyTightSpace X

/-- Open Problem 4.1.4 (Sec. 4.1, p. 225; countable tightness subgroup; Type A (ZFC)):
does every compact Hausdorff topological group contain a dense subgroup of countable tightness? -/
def At414CompactGroupDenseCountablyTightSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G →
    ∃ H : Subgroup G, Dense (H : Set G) ∧ CountablyTightSpace H

/-- Open Problem 4.1.4 (Sec. 4.1, p. 225; sequential subgroup; Type A (ZFC)): does every
compact Hausdorff topological group contain a dense sequential subgroup? -/
def At414CompactGroupDenseSequentialSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G →
    ∃ H : Subgroup G, Dense (H : Set G) ∧ SequentialSpace H

/-- Open Problem 4.1.4 (Sec. 4.1, p. 225; countably compact `ℵ₀`-monolithic subgroup;
Type A (ZFC)): does every compact Hausdorff topological group contain a dense countably compact
`ℵ₀`-monolithic subgroup of countable tightness? -/
def At414CompactGroupDenseCountablyCompactMonolithicTightSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G →
    ∃ H : Subgroup G, Dense (H : Set G) ∧ CountablyCompactSpace H ∧
      IsAlephZeroMonolithic H ∧ CountablyTightSpace H

/-- Open Problem 4.1.5 (Sec. 4.1, p. 225; Hausdorff case; Type A (ZFC)): is every compact
`G_δ` subset of a Hausdorff paratopological group dyadic? -/
def At415CompactGDeltaSubsetHausdorffParaDyadic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsParatopologicalGroup G → T2Space G → IsCompact K → IsGδ K → DyadicSpace K

/-- Open Problem 4.1.5 (Sec. 4.1, p. 225; Type A (ZFC)): is every compact `G_δ` subset of a
Tychonoff paratopological group dyadic? -/
def At415CompactGDeltaSubsetTychonoffParaDyadic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsParatopologicalGroup G → T35Space G → IsCompact K → IsGδ K → DyadicSpace K

/-- Open Problem 4.1.6 (Sec. 4.1, p. 225; Type A (ZFC)): is every compact `G_δ` subset of a
Hausdorff semitopological group dyadic? -/
def At416CompactGDeltaSubsetHausdorffSemiDyadic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsSemitopologicalGroup G → T2Space G → IsCompact K → IsGδ K → DyadicSpace K

/-- Open Problem 4.1.7 (Sec. 4.1, p. 225; Type A (ZFC)): does every homogeneous compact
Hausdorff space contain a dense subspace of countable tightness? -/
def At417HomogeneousCompactDenseCountablyTightSubspace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsHomogeneousSpace X →
    ∃ D : Set X, Dense D ∧ CountablyTightSpace D

/-- Open Problem 4.2.1 (Sec. 4.2, p. 230; Type A (ZFC)): does there exist in ZFC a
hereditarily normal (`T₅`) countably compact non-compact Hausdorff topological group? -/
def At421ZfcHereditarilyNormalCountablyCompactNonCompactGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T5Space G ∧ CountablyCompactSpace G ∧ ¬ CompactSpace G

/-- Open Problem 4.2.2 (Sec. 4.2, p. 230; Type A (ZFC)): is every monolithic hereditarily
normal countably compact Hausdorff topological group compact? -/
def At422MonolithicHereditarilyNormalCountablyCompactGroupCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T5Space G → IsMonolithicSpace G →
    CountablyCompactSpace G → CompactSpace G

/-- Open Problem 4.2.3 (Sec. 4.2, p. 230; Type A (ZFC)): does every monolithic
non-metrizable countably compact Hausdorff topological group contain an uncountable discrete
subspace? -/
def At423MonolithicNonMetrizableCountablyCompactGroupUncountableDiscrete : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsMonolithicSpace G →
    CountablyCompactSpace G → ¬ MetrizableSpace G →
    ∃ D : Set G, ¬ D.Countable ∧ IsDiscrete D

/-- Open Problem 4.2.4 (Sec. 4.2, p. 230; Type A (ZFC)): does every non-metrizable
sequentially compact Hausdorff topological group contain an uncountable discrete subspace? -/
def At424NonMetrizableSeqCompactGroupUncountableDiscrete : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SeqCompactSpace G → ¬ MetrizableSpace G →
    ∃ D : Set G, ¬ D.Countable ∧ IsDiscrete D

/-- Open Problem 4.2.5 (Sec. 4.2, p. 230; countable tightness; Type A (ZFC)): does every
countably compact Hausdorff topological group contain a dense subspace of countable tightness? -/
def At425CountablyCompactGroupDenseCountablyTightSubspace : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    ∃ X : Set G, Dense X ∧ CountablyTightSpace X

/-- Open Problem 4.2.5 (Sec. 4.2, p. 230; sequential; Type A (ZFC)): does every countably
compact Hausdorff topological group contain a dense sequential subspace? -/
def At425CountablyCompactGroupDenseSequentialSubspace : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    ∃ X : Set G, Dense X ∧ SequentialSpace X

/-- Open Problem 4.3.2 (Sec. 4.3, p. 249; semitopological case; Type A (ZFC)): is every
first-countable Hausdorff semitopological group subparacompact? -/
def At432FirstCountableHausdorffSemiGroupSubparacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → T2Space G → FirstCountableTopology G → IsSubparacompact G

/-- Open Problem 4.3.2 (Sec. 4.3, p. 249; paratopological case; Type A (ZFC)): is every
first-countable Hausdorff paratopological group subparacompact? -/
def At432FirstCountableHausdorffParaGroupSubparacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → FirstCountableTopology G → IsSubparacompact G

/-- Open Problem 4.3.3 (Sec. 4.3, p. 249; Type A (ZFC)): is every first-countable regular
`T₁` (Tychonoff) paratopological group subparacompact? -/
def At433FirstCountableRegularParaGroupSubparacompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    FirstCountableTopology G → IsSubparacompact G

/-- Open Problem 4.4.2 (Sec. 4.4, p. 254; Type A (ZFC)): does every Abelian group admit a
Hausdorff topological group topology making it Lindelöf? -/
def At442EveryAbelianGroupAdmitsLindelofGroupTopology : Prop :=
  ∀ (G : Type) [CommGroup G],
    ∃ t : TopologicalSpace G,
      @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ @LindelofSpace G t

/-- Open Problem 4.4.3 (Sec. 4.4, p. 254; Type A (ZFC)): is every linearly Lindelöf
Hausdorff `P`-group Lindelöf? -/
def At443LinearlyLindelofPGroupIsLindelof : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsPSpace G → LinearlyLindelofSpace G → LindelofSpace G

/-- Open Problem 4.4.4 (Sec. 4.4, p. 254; paratopological case; Type A (ZFC)): must every
regular `T₁` paratopological group that is a Lindelöf `P`-space be a topological group? -/
def At444RegularLindelofPParaIsGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    LindelofSpace G → IsPSpace G → IsTopologicalGroup G

/-- Open Problem 4.4.4 (Sec. 4.4, p. 254; semitopological case; Type A (ZFC)): must every
regular `T₁` semitopological group that is a Lindelöf `P`-space be a topological group? -/
def At444RegularLindelofPSemiIsGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → RegularSpace G → T1Space G →
    LindelofSpace G → IsPSpace G → IsTopologicalGroup G

/-- Open Problem 4.4.5 (Sec. 4.4, p. 254; all topologies; Type A (ZFC)): does there exist a
non-discrete Hausdorff Lindelöf `P`-group such that every strictly finer topology on `G` has an
isolated point? -/
def At445NonDiscreteLindelofPGroupMaximalNoIsolatedStrongerTopology : Prop :=
  ∃ (G : Type) (_ : Group G) (t : TopologicalSpace G),
    @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ ¬ @DiscreteTopology G t ∧
    @LindelofSpace G t ∧ @IsPSpace G t ∧
    ∀ t' : TopologicalSpace G, t' < t → ∃ x : G, @IsOpen G t' {x}

/-- Open Problem 4.4.5 (Sec. 4.4, p. 254; group topologies; Type A (ZFC)): does there exist
a non-discrete Hausdorff Lindelöf `P`-group such that every strictly finer group topology on `G`
has an isolated point? -/
def At445NonDiscreteLindelofPGroupMaximalNoIsolatedStrongerGroupTopology : Prop :=
  ∃ (G : Type) (_ : Group G) (t : TopologicalSpace G),
    @IsTopologicalGroup G t _ ∧ @T2Space G t ∧ ¬ @DiscreteTopology G t ∧
    @LindelofSpace G t ∧ @IsPSpace G t ∧
    ∀ t' : TopologicalSpace G, t' < t → @IsTopologicalGroup G t' _ →
      ∃ x : G, @IsOpen G t' {x}

/-- Open Problem 4.4.6 (Sec. 4.4, p. 255; Type A (ZFC)): for every uncountable cardinal `τ`,
does there exist a Hausdorff Lindelöf `P`-group `U` mapping continuously onto every Hausdorff
Lindelöf `P`-group of weight at most `τ`? -/
def At446UniversalContinuousImageLindelofPGroupWeight : Prop :=
  ∀ τ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) < τ →
    ∃ (U : Type) (_ : Group U) (_ : TopologicalSpace U),
      IsTopologicalGroup U ∧ T2Space U ∧ LindelofSpace U ∧ IsPSpace U ∧
      ∀ (G : Type) [Group G] [TopologicalSpace G],
        IsTopologicalGroup G → T2Space G → LindelofSpace G → IsPSpace G →
        topWeight G ≤ τ → ∃ f : U → G, Continuous f ∧ Surjective f

/-- Open Problem 4.4.8 (Sec. 4.4, p. 255; part 1; Type A (ZFC)): does every non-discrete
Hausdorff Lindelöf `P`-group contain a Lindelöf subgroup of cardinality `ℵ₁`? -/
def At448NonDiscreteLindelofPGroupLindelofSubgroupAlephOne : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → ¬ DiscreteTopology G →
    LindelofSpace G → IsPSpace G →
    ∃ H : Subgroup G, LindelofSpace H ∧ #(H : Set G) = (Cardinal.aleph 1 : Cardinal.{0})

/-- Open Problem 4.4.8 (Sec. 4.4, p. 255; part 2, subgroup; Type A (ZFC)): does every
non-discrete Hausdorff Lindelöf `P`-group `G` have a subgroup `H` of index `ℵ₁`? -/
def At448NonDiscreteLindelofPGroupSubgroupIndexAlephOne : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → ¬ DiscreteTopology G →
    LindelofSpace G → IsPSpace G →
    ∃ (H : Subgroup G) (Q : Type) (q : G → Q),
      Surjective q ∧ (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) ∧
      #Q = (Cardinal.aleph 1 : Cardinal.{0})

/-- Open Problem 4.4.8 (Sec. 4.4, p. 255; part 2, closed subgroup; Type A (ZFC)): does
every non-discrete Hausdorff Lindelöf `P`-group `G` have a closed subgroup `H` of index `ℵ₁`? -/
def At448NonDiscreteLindelofPGroupClosedSubgroupIndexAlephOne : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → ¬ DiscreteTopology G →
    LindelofSpace G → IsPSpace G →
    ∃ (H : Subgroup G) (Q : Type) (q : G → Q),
      IsClosed (H : Set G) ∧ Surjective q ∧
      (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) ∧
      #Q = (Cardinal.aleph 1 : Cardinal.{0})

/-- Open Problem 4.5.1 (Sec. 4.5, p. 264; Type A (ZFC)): is every subgroup of an extremally
disconnected Hausdorff topological group extremally disconnected? -/
def At451AllSubgroupsExtremallyDisconnectedGroupED : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsTopologicalGroup G → T2Space G → ExtremallyDisconnected G → ExtremallyDisconnected H

/-- Open Problem 4.5.2 (Sec. 4.5, p. 264; Type A (ZFC)): is every compact subspace of an
extremally disconnected regular `T₁` (Tychonoff) paratopological group finite? -/
def At452CompactSubspaceExtremallyDisconnectedRegularParaFinite : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    ExtremallyDisconnected G → IsCompact K → K.Finite

/-- Open Problem 4.5.3 (Sec. 4.5, p. 264; Tychonoff case; Type A (ZFC)): is every compact
subspace of an extremally disconnected Tychonoff quasitopological group finite? -/
def At453CompactSubspaceExtremallyDisconnectedTychonoffQuasiFinite : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsQuasitopologicalGroup G → T35Space G →
    ExtremallyDisconnected G → IsCompact K → K.Finite

/-- Open Problem 4.5.3 (Sec. 4.5, p. 264; regular case; Type A (ZFC)): is every compact
subspace of an extremally disconnected regular `T₁` quasitopological group finite? -/
def At453CompactSubspaceExtremallyDisconnectedRegularQuasiFinite : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (K : Set G),
    IsQuasitopologicalGroup G → RegularSpace G → T1Space G →
    ExtremallyDisconnected G → IsCompact K → K.Finite

/-- Open Problem 4.5.5 (Sec. 4.5, p. 264; Type A (ZFC)): does every extremally disconnected
Hausdorff quasitopological group contain an open-and-closed Abelian subgroup? -/
def At455ExtremallyDisconnectedQuasiOpenClosedAbelianSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsQuasitopologicalGroup G → T2Space G → ExtremallyDisconnected G →
    ∃ H : Subgroup G, IsClopen (H : Set G) ∧ ∀ a ∈ H, ∀ b ∈ H, a * b = b * a

/-- Open Problem 4.6.1 (Sec. 4.6, p. 272; Type A (ZFC)): if a Hausdorff topological group
`G` satisfies `G = F · M` with `F` compact of countable tightness and `M` first-countable and
closed, must `G` be metrizable? -/
def At461GroupProductCountablyTightCompactAndFirstCountableClosedMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (F M : Set G),
    IsTopologicalGroup G → T2Space G → IsCompact F → CountablyTightSpace F →
    IsClosed M → FirstCountableTopology M →
    (∀ g : G, ∃ a ∈ F, ∃ b ∈ M, a * b = g) → MetrizableSpace G

/-- Open Problem 4.6.2 (Sec. 4.6, p. 272; Type A (ZFC)): does `ℝ^{ω₁}` contain a discrete
subspace `A` having a countably compact grasp on `ℝ^{ω₁}`? -/
def At462RealPowerOmegaOneDiscreteSubspaceCountablyCompactGrasp : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A B : Set (I → ℝ), IsDiscrete A ∧ CountablyCompactSpace B ∧
      ∀ g : I → ℝ, ∃ a ∈ A, ∃ b ∈ B, a + b = g

/-- Open Problem 4.6.3 (Sec. 4.6, p. 272; Type A (ZFC)): does `ℝ^{ω₁}` contain two discrete
subspaces `A` and `B` with `A + B = ℝ^{ω₁}`? -/
def At463RealPowerOmegaOneDiscreteSubspaceDiscreteGrasp : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A B : Set (I → ℝ), IsDiscrete A ∧ IsDiscrete B ∧
      ∀ g : I → ℝ, ∃ a ∈ A, ∃ b ∈ B, a + b = g

/-- Open Problem 4.6.4 (Sec. 4.6, p. 272; Type A (ZFC)): does `ℝ^{ω₁}` contain a discrete
subspace `A` having a locally compact grasp on `ℝ^{ω₁}`? -/
def At464RealPowerOmegaOneDiscreteSubspaceLocallyCompactGrasp : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A B : Set (I → ℝ), IsDiscrete A ∧ LocallyCompactSpace B ∧
      ∀ g : I → ℝ, ∃ a ∈ A, ∃ b ∈ B, a + b = g

/-- Open Problem 4.6.5 (Sec. 4.6, p. 272; discrete case; Type A (ZFC)): does `ℝ^{ω₁}`
contain a discrete subspace that algebraically generates `ℝ^{ω₁}`? -/
def At465RealPowerOmegaOneDiscreteGeneratingSubspace : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A : Set (I → ℝ), IsDiscrete A ∧
      ∀ H : AddSubgroup (I → ℝ), A ⊆ (H : Set (I → ℝ)) → ∀ g : I → ℝ, g ∈ H

/-- Open Problem 4.6.5 (Sec. 4.6, p. 272; metrizable case; Type A (ZFC)): does `ℝ^{ω₁}`
contain a metrizable subspace that algebraically generates `ℝ^{ω₁}`? -/
def At465RealPowerOmegaOneMetrizableGeneratingSubspace : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A : Set (I → ℝ), MetrizableSpace A ∧
      ∀ H : AddSubgroup (I → ℝ), A ⊆ (H : Set (I → ℝ)) → ∀ g : I → ℝ, g ∈ H

/-- Open Problem 4.6.5 (Sec. 4.6, p. 272; locally compact case; Type A (ZFC)): does `ℝ^{ω₁}`
contain a locally compact subspace that algebraically generates `ℝ^{ω₁}`? -/
def At465RealPowerOmegaOneLocallyCompactGeneratingSubspace : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A : Set (I → ℝ), LocallyCompactSpace A ∧
      ∀ H : AddSubgroup (I → ℝ), A ⊆ (H : Set (I → ℝ)) → ∀ g : I → ℝ, g ∈ H

/-- Open Problem 4.6.6 (Sec. 4.6, p. 272; locally compact case; Type A (ZFC)): does `ℝ^{ω₁}`
contain locally compact subspaces `A` and `B` with `A + B = ℝ^{ω₁}`? -/
def At466RealPowerOmegaOneLocallyCompactSelfGrasp : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A B : Set (I → ℝ), LocallyCompactSpace A ∧ LocallyCompactSpace B ∧
      ∀ g : I → ℝ, ∃ a ∈ A, ∃ b ∈ B, a + b = g

/-- Open Problem 4.6.6 (Sec. 4.6, p. 272; Čech-complete case; Type A (ZFC)): does `ℝ^{ω₁}`
contain Čech-complete subspaces `A` and `B` with `A + B = ℝ^{ω₁}`? -/
def At466RealPowerOmegaOneCechCompleteSelfGrasp : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A B : Set (I → ℝ), IsCechComplete A ∧ IsCechComplete B ∧
      ∀ g : I → ℝ, ∃ a ∈ A, ∃ b ∈ B, a + b = g

/-- Open Problem 4.6.7 (Sec. 4.6, p. 272; Type A (ZFC)): does `ℝ^{ω₁}` contain metrizable
subspaces `A` and `B` with `A + B = ℝ^{ω₁}`? -/
def At467RealPowerOmegaOneMetrizableSelfGrasp : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A B : Set (I → ℝ), MetrizableSpace A ∧ MetrizableSpace B ∧
      ∀ g : I → ℝ, ∃ a ∈ A, ∃ b ∈ B, a + b = g

/-- Open Problem 4.6.8 (Sec. 4.6, p. 272; discrete generating; Type A (ZFC)): does the
`Σ`-product of `ω₁` copies of `ℝ` contain a discrete subspace algebraically generating it? -/
def At468SigmaProductRealsOmegaOneDiscreteGeneratingSubspace : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A : Set (SigmaProduct I ℝ 0), IsDiscrete A ∧
      ∀ H : AddSubgroup (I → ℝ), (∀ a ∈ A, a.val ∈ H) →
        ∀ g : SigmaProduct I ℝ 0, g.val ∈ H

/-- Open Problem 4.6.8 (Sec. 4.6, p. 272; metrizable generating; Type A (ZFC)): does the
`Σ`-product of `ω₁` copies of `ℝ` contain a metrizable subspace algebraically generating it? -/
def At468SigmaProductRealsOmegaOneMetrizableGeneratingSubspace : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A : Set (SigmaProduct I ℝ 0), MetrizableSpace A ∧
      ∀ H : AddSubgroup (I → ℝ), (∀ a ∈ A, a.val ∈ H) →
        ∀ g : SigmaProduct I ℝ 0, g.val ∈ H

/-- Open Problem 4.6.8 (Sec. 4.6, p. 272; locally compact generating; Type A (ZFC)): does
the `Σ`-product of `ω₁` copies of `ℝ` contain a locally compact subspace generating it? -/
def At468SigmaProductRealsOmegaOneLocallyCompactGeneratingSubspace : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A : Set (SigmaProduct I ℝ 0), LocallyCompactSpace A ∧
      ∀ H : AddSubgroup (I → ℝ), (∀ a ∈ A, a.val ∈ H) →
        ∀ g : SigmaProduct I ℝ 0, g.val ∈ H

/-- Open Problem 4.6.8 (Sec. 4.6, p. 272; Čech-complete grasp; Type A (ZFC)): does the
`Σ`-product of `ω₁` copies of `ℝ` contain Čech-complete subspaces `A` and `B` with `A + B` equal
to the whole `Σ`-product? -/
def At468SigmaProductRealsOmegaOneCechCompleteSelfGrasp : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A B : Set (SigmaProduct I ℝ 0), IsCechComplete A ∧ IsCechComplete B ∧
      ∀ g : SigmaProduct I ℝ 0, ∃ a ∈ A, ∃ b ∈ B, a.val + b.val = g.val

/-- Open Problem 4.6.8 (Sec. 4.6, p. 272; locally compact grasp; Type A (ZFC)): does the
`Σ`-product of `ω₁` copies of `ℝ` contain locally compact subspaces `A` and `B` with `A + B`
equal to the whole `Σ`-product? -/
def At468SigmaProductRealsOmegaOneLocallyCompactSelfGrasp : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A B : Set (SigmaProduct I ℝ 0), LocallyCompactSpace A ∧ LocallyCompactSpace B ∧
      ∀ g : SigmaProduct I ℝ 0, ∃ a ∈ A, ∃ b ∈ B, a.val + b.val = g.val

/-- Open Problem 4.6.8 (Sec. 4.6, p. 272; metrizable grasp; Type A (ZFC)): does the
`Σ`-product of `ω₁` copies of `ℝ` contain metrizable subspaces `A` and `B` with `A + B` equal to
the whole `Σ`-product? -/
def At468SigmaProductRealsOmegaOneMetrizableSelfGrasp : Prop :=
  ∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ A B : Set (SigmaProduct I ℝ 0), MetrizableSpace A ∧ MetrizableSpace B ∧
      ∀ g : SigmaProduct I ℝ 0, ∃ a ∈ A, ∃ b ∈ B, a.val + b.val = g.val

/-- Open Problem 4.7.1 (Sec. 4.7, p. 281; general case; Type A (ZFC)): does every
first-countable Tychonoff space embed into a Fréchet-Urysohn Hausdorff topological group? -/
def At471FirstCountableTychonoffEmbedsInFrechetGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → FirstCountableTopology X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ FrechetUrysohnSpace G ∧ IsEmbedding e

/-- Open Problem 4.7.1 (Sec. 4.7, p. 281; compact case; Type A (ZFC)): does every
first-countable compact Hausdorff space embed into a Fréchet-Urysohn Hausdorff topological group? -/
def At471FirstCountableCompactEmbedsInFrechetGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X → FirstCountableTopology X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ FrechetUrysohnSpace G ∧ IsEmbedding e

/-- Open Problem 4.7.3 (Sec. 4.7, p. 281; Type A (ZFC)): is the product of a radial
Hausdorff topological group and a nested Hausdorff topological group radial? -/
def At473ProductRadialGroupAndNestedGroupRadial : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → RadialSpace G →
    IsNestedGroup H → T2Space H → RadialSpace (G × H)

/-- Open Problem 4.7.6 (Sec. 4.7, p. 282; general case; Type A (ZFC)): is every countably
compact sequential Hausdorff topological group Fréchet-Urysohn? -/
def At476CountablyCompactSequentialGroupFrechet : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    SequentialSpace G → FrechetUrysohnSpace G

/-- Open Problem 4.7.6 (Sec. 4.7, p. 282; normal case; Type A (ZFC)): is every normal
countably compact sequential Hausdorff topological group Fréchet-Urysohn? -/
def At476NormalCountablyCompactSequentialGroupFrechet : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → NormalSpace G → CountablyCompactSpace G →
    SequentialSpace G → FrechetUrysohnSpace G

/-- Open Problem 4.7.7 (Sec. 4.7, p. 282; Type A (ZFC)): if a Hausdorff topological group
`G` has a Hausdorff compactification `bG` of countable tightness at every point of `G`, must `G`
be metrizable? -/
def At477GroupCompactificationCountablyTightAtGroupPointsMetrizable : Prop :=
  ∀ (G bG : Type) [Group G] [TopologicalSpace G] [TopologicalSpace bG] (e : G → bG),
    IsTopologicalGroup G → T2Space G → CompactSpace bG → T2Space bG →
    IsEmbedding e → Dense (range e) →
    (∀ (x : G) (A : Set bG), e x ∈ closure A → ∃ C ⊆ A, C.Countable ∧ e x ∈ closure C) →
    MetrizableSpace G

/-- Open Problem 4.7.8 (Sec. 4.7, p. 282; Type A (ZFC)): if a Hausdorff topological group
`G` has a Hausdorff compactification `bG` admitting no continuous surjection onto `[0, 1]^{ω₁}`,
must `G` be metrizable? -/
def At478GroupCompactificationCountableDyadicityIndexMetrizable : Prop :=
  ∀ (G bG : Type) [Group G] [TopologicalSpace G] [TopologicalSpace bG] (e : G → bG),
    IsTopologicalGroup G → T2Space G → CompactSpace bG → T2Space bG →
    IsEmbedding e → Dense (range e) →
    (∀ I : Type, #I = (Cardinal.aleph 1 : Cardinal.{0}) →
      ¬ ∃ f : bG → (I → Set.Icc (0 : ℝ) 1), Continuous f ∧ Surjective f) →
    MetrizableSpace G

/-! ### Chapter 5: Cardinal Invariants of Topological Groups -/

/-- Open Problem 5.1.5 (Sec. 5.1, p. 296; Type A (ZFC)): for any two Lindelöf Hausdorff
topological groups `G₁` and `G₂`, does there exist a Lindelöf Hausdorff topological group
containing both as topological subgroups? -/
def At515TwoLindelofGroupsEmbedInLindelofGroup : Prop :=
  ∀ (G₁ G₂ : Type) [Group G₁] [TopologicalSpace G₁] [Group G₂] [TopologicalSpace G₂],
    IsTopologicalGroup G₁ → T2Space G₁ → LindelofSpace G₁ →
    IsTopologicalGroup G₂ → T2Space G₂ → LindelofSpace G₂ →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e₁ : G₁ →* G) (e₂ : G₂ →* G),
      IsTopologicalGroup G ∧ T2Space G ∧ LindelofSpace G ∧
      IsEmbedding (e₁ : G₁ → G) ∧ IsEmbedding (e₂ : G₂ → G)

/-- Open Problem 5.1.6 (Sec. 5.1, p. 296; Type A (ZFC)): for any two Lindelöf Hausdorff
topological groups `G₁` and `G₂`, does there exist a Lindelöf Hausdorff topological group
containing both as closed topological subgroups? -/
def At516TwoLindelofGroupsClosedEmbedInLindelofGroup : Prop :=
  ∀ (G₁ G₂ : Type) [Group G₁] [TopologicalSpace G₁] [Group G₂] [TopologicalSpace G₂],
    IsTopologicalGroup G₁ → T2Space G₁ → LindelofSpace G₁ →
    IsTopologicalGroup G₂ → T2Space G₂ → LindelofSpace G₂ →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e₁ : G₁ →* G) (e₂ : G₂ →* G),
      IsTopologicalGroup G ∧ T2Space G ∧ LindelofSpace G ∧
      IsClosedEmbedding (e₁ : G₁ → G) ∧ IsClosedEmbedding (e₂ : G₂ → G)

/-- Open Problem 5.1.7 (Sec. 5.1, p. 296; subgroups; Type A (ZFC)): for every countable
family of Lindelöf Hausdorff topological groups, does there exist a Lindelöf Hausdorff
topological group containing each of them as a topological subgroup? -/
def At517CountableFamilyLindelofGroupsEmbedInLindelofGroup : Prop :=
  ∀ (F : ℕ → Type) [∀ n, Group (F n)] [∀ n, TopologicalSpace (F n)],
    (∀ n, IsTopologicalGroup (F n) ∧ T2Space (F n) ∧ LindelofSpace (F n)) →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ LindelofSpace G ∧
      ∀ n, ∃ e : F n →* G, IsEmbedding (e : F n → G)

/-- Open Problem 5.1.7 (Sec. 5.1, p. 296; closed subgroups; Type A (ZFC)): for every
countable family of Lindelöf Hausdorff topological groups, does there exist a Lindelöf Hausdorff
topological group containing each of them as a closed topological subgroup? -/
def At517CountableFamilyLindelofGroupsClosedEmbedInLindelofGroup : Prop :=
  ∀ (F : ℕ → Type) [∀ n, Group (F n)] [∀ n, TopologicalSpace (F n)],
    (∀ n, IsTopologicalGroup (F n) ∧ T2Space (F n) ∧ LindelofSpace (F n)) →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ LindelofSpace G ∧
      ∀ n, ∃ e : F n →* G, IsClosedEmbedding (e : F n → G)

/-- Open Problem 5.1.8 (Sec. 5.1, p. 296; Type A (ZFC)): is every `ω`-narrow Hausdorff
paratopological group topologically isomorphic to a subgroup of a product of Lindelöf
Hausdorff paratopological groups? -/
def At518OmegaNarrowParaSubgroupOfProductLindelofPara : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → IsOmegaNarrowSubset (univ : Set G) →
    ∃ (ι : Type) (H : ι → Type) (_ : ∀ i, Group (H i)) (_ : ∀ i, TopologicalSpace (H i))
      (e : G → ∀ i, H i),
      (∀ i, IsParatopologicalGroup (H i) ∧ T2Space (H i) ∧ LindelofSpace (H i)) ∧
      (∀ x y : G, ∀ i : ι, e (x * y) i = e x i * e y i) ∧ IsEmbedding e

/-- Open Problem 5.1.9 (Sec. 5.1, p. 296; Type A (ZFC)): if `A` and `B` are `ω`-narrow
subsets of a Hausdorff paratopological group `G`, must `A · B` be `ω`-narrow in `G`? -/
def At519ProductTwoOmegaNarrowSubsetsParaOmegaNarrow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (A B : Set G),
    IsParatopologicalGroup G → T2Space G →
    IsOmegaNarrowSubset A → IsOmegaNarrowSubset B →
    IsOmegaNarrowSubset {g : G | ∃ a ∈ A, ∃ b ∈ B, g = a * b}

/-- Open Problem 5.1.10 (Sec. 5.1, p. 296; Type A (ZFC)): if `f : G →* H` is a continuous
surjection from a Lindelöf Hausdorff group `G` onto a metrizable group `H` and `M ≤ H` is any
subgroup, must `f ⁻¹' M` be Lindelöf? -/
def At5110PreimageSubgroupMetrizableQuotientLindelofGroup : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H]
    (f : G →* H) (M : Subgroup H),
    IsTopologicalGroup G → T2Space G → LindelofSpace G →
    IsTopologicalGroup H → MetrizableSpace H →
    Continuous f → Surjective f → LindelofSpace ((f : G → H) ⁻¹' (M : Set H))

/-- Open Problem 5.1.11 (Sec. 5.1, p. 296; Type A (ZFC)): is every paracompact `ω`-narrow
strongly `σ`-discrete Hausdorff topological group Lindelöf? -/
def At5111ParacompactOmegaNarrowStronglySigmaDiscreteGroupLindelof : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsOmegaNarrowGroup G → T2Space G → ParacompactSpace G →
    IsStronglySigmaDiscrete G → LindelofSpace G

/-- Open Problem 5.1.12 (Guran, Sec. 5.1, p. 296; Type A (ZFC)): if every open neighborhood
`U` of `1` in a Hausdorff topological group `G` admits a countable `M ⊆ G` with `U · M · U = G`,
must `G` be `ω`-narrow? -/
def At5112GuranCountableTwoSidedCoverImpliesOmegaNarrow : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    (∀ U : Set G, IsOpen U → (1 : G) ∈ U →
      ∃ M : Set G, M.Countable ∧ ∀ g : G, ∃ u₁ ∈ U, ∃ m ∈ M, ∃ u₂ ∈ U, g = u₁ * m * u₂) →
    IsOmegaNarrowGroup G

/-- Open Problem 5.2.1 (Sec. 5.2, p. 302; Hausdorff case; Type A (ZFC)): if a Hausdorff
paratopological group `G` has a dense `τ`-narrow subgroup, must `G` be `τ`-narrow? -/
def At521DenseKappaNarrowSubgroupHausdorffParaIsKappaNarrow : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsParatopologicalGroup G → T2Space G →
    Dense (H : Set G) → IsLeftKappaNarrow H τ → IsLeftKappaNarrow G τ

/-- Open Problem 5.2.1 (Sec. 5.2, p. 302; regular/Tychonoff case; Type A (ZFC)): if a
regular `T₁` paratopological group `G` has a dense `τ`-narrow subgroup, must `G` be `τ`-narrow? -/
def At521DenseKappaNarrowSubgroupRegularParaIsKappaNarrow : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsParatopologicalGroup G → RegularSpace G → T1Space G →
    Dense (H : Set G) → IsLeftKappaNarrow H τ → IsLeftKappaNarrow G τ

/-- Open Problem 5.2.2 (Sec. 5.2, p. 302; Hausdorff case; Type A (ZFC)): if a Hausdorff
quasitopological group `G` has a dense `τ`-narrow subgroup, must `G` be `τ`-narrow? -/
def At522DenseKappaNarrowSubgroupHausdorffQuasiIsKappaNarrow : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsQuasitopologicalGroup G → T2Space G →
    Dense (H : Set G) → IsLeftKappaNarrow H τ → IsLeftKappaNarrow G τ

/-- Open Problem 5.2.2 (Sec. 5.2, p. 302; regular case; Type A (ZFC)): if a regular `T₁`
quasitopological group `G` has a dense `τ`-narrow subgroup, must `G` be `τ`-narrow? -/
def At522DenseKappaNarrowSubgroupRegularQuasiIsKappaNarrow : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsQuasitopologicalGroup G → RegularSpace G → T1Space G →
    Dense (H : Set G) → IsLeftKappaNarrow H τ → IsLeftKappaNarrow G τ

/-- Open Problem 5.2.2 (Sec. 5.2, p. 302; Tychonoff case; Type A (ZFC)): if a Tychonoff
quasitopological group `G` has a dense `τ`-narrow subgroup, must `G` be `τ`-narrow? -/
def At522DenseKappaNarrowSubgroupTychonoffQuasiIsKappaNarrow : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsQuasitopologicalGroup G → T35Space G →
    Dense (H : Set G) → IsLeftKappaNarrow H τ → IsLeftKappaNarrow G τ

/-- Open Problem 5.2.3 (Sec. 5.2, p. 302; Hausdorff case; Type A (ZFC)): does every
`τ`-narrow Hausdorff paratopological group `G` with `ψ(G) ≤ τ` satisfy `#G ≤ 2^τ`? -/
def At523KappaNarrowHausdorffParaPseudocharCardBound : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsParatopologicalGroup G → T2Space G →
    IsLeftKappaNarrow G τ → topPseudocharacter G ≤ τ → #G ≤ (2 : Cardinal.{0}) ^ τ

/-- Open Problem 5.2.3 (Sec. 5.2, p. 302; regular/Tychonoff case; Type A (ZFC)): does every
`τ`-narrow regular `T₁` paratopological group `G` with `ψ(G) ≤ τ` satisfy `#G ≤ 2^τ`? -/
def At523KappaNarrowRegularParaPseudocharCardBound : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsParatopologicalGroup G → RegularSpace G → T1Space G →
    IsLeftKappaNarrow G τ → topPseudocharacter G ≤ τ → #G ≤ (2 : Cardinal.{0}) ^ τ

/-- Open Problem 5.2.4 (Sec. 5.2, p. 302; Hausdorff case; Type A (ZFC)): does every
`τ`-narrow Hausdorff quasitopological group `G` with `ψ(G) ≤ τ` satisfy `#G ≤ 2^τ`? -/
def At524KappaNarrowHausdorffQuasiPseudocharCardBound : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsQuasitopologicalGroup G → T2Space G →
    IsLeftKappaNarrow G τ → topPseudocharacter G ≤ τ → #G ≤ (2 : Cardinal.{0}) ^ τ

/-- Open Problem 5.2.4 (Sec. 5.2, p. 302; regular case; Type A (ZFC)): does every
`τ`-narrow regular `T₁` quasitopological group `G` with `ψ(G) ≤ τ` satisfy `#G ≤ 2^τ`? -/
def At524KappaNarrowRegularQuasiPseudocharCardBound : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsQuasitopologicalGroup G → RegularSpace G → T1Space G →
    IsLeftKappaNarrow G τ → topPseudocharacter G ≤ τ → #G ≤ (2 : Cardinal.{0}) ^ τ

/-- Open Problem 5.2.4 (Sec. 5.2, p. 302; Tychonoff case; Type A (ZFC)): does every
`τ`-narrow Tychonoff quasitopological group `G` with `ψ(G) ≤ τ` satisfy `#G ≤ 2^τ`? -/
def At524KappaNarrowTychonoffQuasiPseudocharCardBound : Prop :=
  ∀ (τ : Cardinal.{0}) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) ≤ τ → IsQuasitopologicalGroup G → T35Space G →
    IsLeftKappaNarrow G τ → topPseudocharacter G ≤ τ → #G ≤ (2 : Cardinal.{0}) ^ τ

/-- Open Problem 5.2.5 (Sec. 5.2, p. 302; Type A (ZFC)): does every Lindelöf regular `T₁`
paratopological group of countable pseudocharacter admit a continuous isomorphism onto a regular
`T₁` second-countable paratopological group? -/
def At525LindelofRegularParaCountablePseudocharIsoSecondCountable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G → LindelofSpace G →
    topPseudocharacter G ≤ (ℵ₀ : Cardinal.{0}) →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (f : G →* H),
      IsParatopologicalGroup H ∧ RegularSpace H ∧ T1Space H ∧
      SecondCountableTopology H ∧ Continuous f ∧ Bijective f

/-- Open Problem 5.2.6 (Sec. 5.2, p. 302; paratopological case; Type A (ZFC)): is every
Lindelöf Hausdorff paratopological group `ω`-balanced (`inv(G) ≤ ω`)? -/
def At526LindelofParaOmegaBalanced : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → LindelofSpace G → IsOmegaBalancedGroup G

/-- Open Problem 5.2.6 (Sec. 5.2, p. 302; semitopological case; Type A (ZFC)): is every
Lindelöf Hausdorff semitopological group `ω`-balanced (`inv(G) ≤ ω`)? -/
def At526LindelofSemiOmegaBalanced : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → T2Space G → LindelofSpace G → IsOmegaBalancedGroup G

/-- Open Problem 5.2.8 (Sec. 5.2, p. 302; Type A (ZFC)): does there exist in ZFC a
Hausdorff paratopological group `G` of countable tightness such that `G × G` fails to have
countable tightness? -/
def At528ZfcParaCountablyTightNonCountablyTightSquare : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsParatopologicalGroup G ∧ T2Space G ∧ CountablyTightSpace G ∧
    ¬ CountablyTightSpace (G × G)

/-- Open Problem 5.2.9 (Sec. 5.2, p. 303; Type A (ZFC)): for every infinite cardinal `τ`,
does there exist a Hausdorff topological group of weight `≤ τ` containing every Hausdorff
topological group of weight `≤ τ` as a topological subgroup? -/
def At529UniversalGroupEveryInfiniteWeight : Prop :=
  ∀ τ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ τ →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ topWeight G ≤ τ ∧
      ∀ (H : Type) [Group H] [TopologicalSpace H],
        IsTopologicalGroup H → T2Space H → topWeight H ≤ τ →
        ∃ e : H →* G, IsEmbedding (e : H → G)

/-- Open Problem 5.2.10 (Sec. 5.2, p. 303; Type A (ZFC)): for every infinite cardinal `τ`,
does there exist a Hausdorff Abelian topological group of weight `≤ τ` containing every
Hausdorff Abelian topological group of weight `≤ τ` as a topological subgroup? -/
def At5210UniversalAbelianGroupEveryInfiniteWeight : Prop :=
  ∀ τ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ τ →
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsTopologicalGroup G ∧ T2Space G ∧ topWeight G ≤ τ ∧
      ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
        IsTopologicalGroup H → T2Space H → topWeight H ≤ τ →
        ∃ e : H →* G, IsEmbedding (e : H → G)

/-- Open Problem 5.2.11 (Sec. 5.2, p. 303; Type A (ZFC)): does there exist a regular `T₁`
second-countable paratopological group containing every regular `T₁` second-countable
paratopological group as a topological subgroup? -/
def At5211UniversalRegularSecondCountableParaGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsParatopologicalGroup G ∧ RegularSpace G ∧ T1Space G ∧ SecondCountableTopology G ∧
    ∀ (H : Type) [Group H] [TopologicalSpace H],
      IsParatopologicalGroup H → RegularSpace H → T1Space H → SecondCountableTopology H →
      ∃ e : H →* G, IsEmbedding (e : H → G)

/-- Open Problem 5.2.12 (Sec. 5.2, p. 303; Type A (ZFC)): does there exist a regular `T₁`
second-countable Abelian paratopological group containing every regular `T₁` second-countable
Abelian paratopological group as a topological subgroup? -/
def At5212UniversalRegularSecondCountableAbelianParaGroup : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsParatopologicalGroup G ∧ RegularSpace G ∧ T1Space G ∧ SecondCountableTopology G ∧
    ∀ (H : Type) [CommGroup H] [TopologicalSpace H],
      IsParatopologicalGroup H → RegularSpace H → T1Space H → SecondCountableTopology H →
      ∃ e : H →* G, IsEmbedding (e : H → G)

/-- Open Problem 5.3.2 (Sec. 5.3, p. 315; `σ`-compact case; Type A (ZFC)): does every
`σ`-compact Hausdorff topological group have countable `δ`-tightness? -/
def At532SigmaCompactGroupDeltaTight : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → SigmaCompactSpace G → IsDeltaTight G

/-- Open Problem 5.3.2 (Sec. 5.3, p. 315; Lindelöf `Σ`-group case; Type A (ZFC)): does
every Lindelöf `Σ`-group have countable `δ`-tightness? -/
def At532LindelofSigmaGroupDeltaTight : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsLindelofSigmaSpace G → IsDeltaTight G

/-- Open Problem 5.3.3 (Sec. 5.3, p. 316; Type A (ZFC)): does every countably compact
Hausdorff topological group have countable `δ`-tightness? -/
def At533CountablyCompactGroupDeltaTight : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → IsDeltaTight G

/-- Open Problem 5.3.4 (Sec. 5.3, p. 316; Type A (ZFC)): is every Lindelöf `Σ`-group of
countable spread cosmic? -/
def At534LindelofSigmaGroupCountableSpreadCosmic : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsLindelofSigmaSpace G →
    topSpread G ≤ (ℵ₀ : Cardinal.{0}) → IsCosmicSpace G

/-- Open Problem 5.3.5 (Sec. 5.3, p. 316; Hausdorff case; Type A (ZFC)): if `F` is a compact
subset of a Hausdorff paratopological group `G`, must the minimal subsemigroup generated by `F`
have countable cellularity? -/
def At535CompactGeneratedSubsemigroupHausdorffParaCcc : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (F : Set G),
    IsParatopologicalGroup G → T2Space G → IsCompact F →
    topCellularity (generatedSubsemigroup F) ≤ (ℵ₀ : Cardinal.{0})

/-- Open Problem 5.3.5 (Sec. 5.3, p. 316; Type A (ZFC)): if `F` is a compact subset of a
regular `T₁` paratopological group `G`, must the minimal subsemigroup generated by `F` have
countable cellularity? -/
def At535CompactGeneratedSubsemigroupRegularParaCcc : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (F : Set G),
    IsParatopologicalGroup G → RegularSpace G → T1Space G → IsCompact F →
    topCellularity (generatedSubsemigroup F) ≤ (ℵ₀ : Cardinal.{0})

/-- Open Problem 5.3.6 (Sec. 5.3, p. 316; Tychonoff case; Type A (ZFC)): is every nonempty
Tychonoff space a closed continuous image of a Hausdorff topological group? -/
def At536TychonoffClosedImageOfGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → T35Space X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (f : G → X),
      IsTopologicalGroup G ∧ T2Space G ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f

/-- Open Problem 5.3.6 (Sec. 5.3, p. 316; regular case; Type A (ZFC)): is every nonempty
regular `T₁` space a closed continuous image of a Hausdorff topological group? -/
def At536RegularClosedImageOfGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → RegularSpace X → T1Space X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (f : G → X),
      IsTopologicalGroup G ∧ T2Space G ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f

/-- Open Problem 5.3.6 (Sec. 5.3, p. 316; Hausdorff case; Type A (ZFC)): is every nonempty
Hausdorff space a closed continuous image of a Hausdorff topological group? -/
def At536HausdorffClosedImageOfGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → T2Space X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (f : G → X),
      IsTopologicalGroup G ∧ T2Space G ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f

/-- Open Problem 5.3.7 (Sec. 5.3, p. 316; Tychonoff case; Type A (ZFC)): is every nonempty
Tychonoff space an open continuous image of a Hausdorff topological group? -/
def At537TychonoffOpenImageOfGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → T35Space X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (f : G → X),
      IsTopologicalGroup G ∧ T2Space G ∧ Continuous f ∧ IsOpenMap f ∧ Surjective f

/-- Open Problem 5.3.7 (Sec. 5.3, p. 316; regular case; Type A (ZFC)): is every nonempty
regular `T₁` space an open continuous image of a Hausdorff topological group? -/
def At537RegularOpenImageOfGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → RegularSpace X → T1Space X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (f : G → X),
      IsTopologicalGroup G ∧ T2Space G ∧ Continuous f ∧ IsOpenMap f ∧ Surjective f

/-- Open Problem 5.3.7 (Sec. 5.3, p. 316; Hausdorff case; Type A (ZFC)): is every nonempty
Hausdorff space an open continuous image of a Hausdorff topological group? -/
def At537HausdorffOpenImageOfGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → T2Space X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (f : G → X),
      IsTopologicalGroup G ∧ T2Space G ∧ Continuous f ∧ IsOpenMap f ∧ Surjective f

/-- Open Problem 5.4.1 (Sec. 5.4, p. 322; Type A (ZFC)): for every infinite Hausdorff
topological group `G`, is `G × G` a continuous image of some subspace of `G`? -/
def At541InfiniteGroupSquareContinuousImageOfSubspace : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → Infinite G →
    ∃ (S : Set G) (f : S → G × G), Continuous f ∧ Surjective f

/-- Open Problem 5.4.2 (Sec. 5.4, p. 322; Type A (ZFC)): does every Lindelöf Hausdorff
topological group of countable tightness have countable cellularity? -/
def At542LindelofGroupCountableTightnessCcc : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LindelofSpace G → CountablyTightSpace G →
    topCellularity G ≤ (ℵ₀ : Cardinal.{0})

/-- Open Problem 5.4.3 (Sec. 5.4, p. 322; Type A (ZFC)): does every `ω`-narrow normal
Hausdorff topological group of countable tightness have countable cellularity? -/
def At543OmegaNarrowNormalGroupCountableTightnessCcc : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsOmegaNarrowGroup G → T2Space G → NormalSpace G → CountablyTightSpace G →
    topCellularity G ≤ (ℵ₀ : Cardinal.{0})

/-- Open Problem 5.4.4 (Sec. 5.4, p. 323; Type A (ZFC)): if `G` is a Lindelöf Hausdorff
topological group with `C_p(G)` Lindelöf, must `G` have countable cellularity? -/
def At544LindelofGroupLindelofCpCcc : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LindelofSpace G → LindelofSpace (CpSpace G) →
    topCellularity G ≤ (ℵ₀ : Cardinal.{0})

/-- Open Problem 5.4.6 (Sec. 5.4, p. 323; `n = 3` case; Type A (ZFC)): if a Hausdorff
topological group `G` has `Nag(G) ≤ τ` (`τ` infinite), is `(τ⁺, 3)` a weak precaliber of `G`? -/
def At546NagamiGroupWeakPrecaliberThree : Prop :=
  ∀ (τ : Cardinal.{0}) (κ : Type) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) ≤ τ → #κ = Order.succ τ →
    IsTopologicalGroup G → T2Space G → IsNagamiLe G τ → HasWeakPrecaliber G κ 3

/-- Open Problem 5.4.6 (Sec. 5.4, p. 323; general `n` case; Type A (ZFC)): if a Hausdorff
topological group `G` has `Nag(G) ≤ τ` (`τ` infinite), is `(τ⁺, n)` a weak precaliber of `G` for
every `n ≥ 2`? -/
def At546NagamiGroupWeakPrecaliberAllN : Prop :=
  ∀ (τ : Cardinal.{0}) (κ : Type) (n : ℕ) (G : Type) [Group G] [TopologicalSpace G],
    (ℵ₀ : Cardinal.{0}) ≤ τ → #κ = Order.succ τ → 2 ≤ n →
    IsTopologicalGroup G → T2Space G → IsNagamiLe G τ → HasWeakPrecaliber G κ n

/-- Open Problem 5.4.6 (Sec. 5.4, p. 323; `σ`-compact case; Type A (ZFC)): is `(ℵ₁, 3)` a
weak precaliber of every `σ`-compact Hausdorff topological group? -/
def At546SigmaCompactGroupWeakPrecaliberAlephOneThree : Prop :=
  ∀ (κ : Type) (G : Type) [Group G] [TopologicalSpace G],
    #κ = (Cardinal.aleph 1 : Cardinal.{0}) →
    IsTopologicalGroup G → T2Space G → SigmaCompactSpace G → HasWeakPrecaliber G κ 3

/-- Open Problem 5.4.7 (Sec. 5.4, p. 323; Type A (ZFC)): does every subgroup of the
`Σ`-product of `I` copies of the discrete group `ℤ` have countable cellularity? -/
def At547SigmaProductDiscreteIntSubgroupsCcc : Prop :=
  letI : TopologicalSpace ℤ := ⊥
  ∀ (I : Type) (H : AddSubgroup (I → ℤ)),
    (∀ f ∈ H, {i : I | f i ≠ 0}.Countable) →
    topCellularity ↥(H : Set (I → ℤ)) ≤ (ℵ₀ : Cardinal.{0})

/-- Open Problem 5.5.1 (Sec. 5.5, p. 328; `o`-tightness; Type A (ZFC)): if `G` has
countable `o`-tightness and `H` is a `σ`-compact Hausdorff topological group, must `G × H` have
countable `o`-tightness? -/
def At551ProductOTightAndSigmaCompactGroupOTight : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsCountablyOTight G →
    IsTopologicalGroup H → T2Space H → SigmaCompactSpace H →
    IsCountablyOTight (G × H)

/-- Open Problem 5.5.1 (Sec. 5.5, p. 328; `G_δ`-tightness; Type A (ZFC)): if `G` has
countable `G_δ`-tightness and `H` is a `σ`-compact Hausdorff topological group, must `G × H`
have countable `G_δ`-tightness? -/
def At551ProductGDeltaTightAndSigmaCompactGroupGDeltaTight : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsGDeltaTight G →
    IsTopologicalGroup H → T2Space H → SigmaCompactSpace H →
    IsGDeltaTight (G × H)

/-- Open Problem 5.5.2 (Sec. 5.5, p. 328; Type A (ZFC)): if `G` has countable `o`-tightness
and `H` is a Lindelöf `Σ`-group, must `G × H` have countable `o`-tightness? -/
def At552ProductOTightAndLindelofSigmaGroupOTight : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsCountablyOTight G →
    IsTopologicalGroup H → T2Space H → IsLindelofSigmaSpace H →
    IsCountablyOTight (G × H)

/-- Open Problem 5.5.3 (Sec. 5.5, p. 328; Type A (ZFC)): if `G` has countable `o`-tightness
and `H` is a Hausdorff `k`-group, must `G × H` have countable `o`-tightness? -/
def At553ProductOTightAndKGroupOTight : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsCountablyOTight G →
    IsTopologicalGroup H → T2Space H → IsKSpace H →
    IsCountablyOTight (G × H)

/-- Open Problem 5.5.4 (Sec. 5.5, p. 328; Type A (ZFC)): does the product of an arbitrary
family of Hausdorff `k`-groups have countable `o`-tightness? -/
def At554ArbitraryProductKGroupsOTight : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsTopologicalGroup (G i) ∧ T2Space (G i) ∧ IsKSpace (G i)) →
    IsCountablyOTight (∀ i, G i)

/-- Open Problem 5.5.5 (Sec. 5.5, p. 328; Type A (ZFC)): does `ot(G × H) = ot(G) · ot(H)`
hold for all Hausdorff topological groups `G` and `H`? -/
def At555ProductOTightnessFormulaGroups : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsTopologicalGroup H → T2Space H →
    topOTightness (G × H) = topOTightness G * topOTightness H

/-- Open Problem 5.6.1 (Sec. 5.6, p. 336; Type A (ZFC)): is the product of two stable
Hausdorff topological groups `ω`-stable? -/
def At561ProductTwoStableGroupsOmegaStable : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsStableSpace G →
    IsTopologicalGroup H → T2Space H → IsStableSpace H →
    IsKappaStable (G × H) (ℵ₀ : Cardinal.{0})

/-- Open Problem 5.6.2 (Sec. 5.6, p. 336; Type A (ZFC)): is the product of a Lindelöf
`Σ`-group and a Hausdorff Lindelöf `P`-group `ω`-stable? -/
def At562ProductLindelofSigmaAndLindelofPGroupOmegaStable : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → IsLindelofSigmaSpace G →
    IsTopologicalGroup H → T2Space H → LindelofSpace H → IsPSpace H →
    IsKappaStable (G × H) (ℵ₀ : Cardinal.{0})

/-- Open Problem 5.7.1 (Sec. 5.7, p. 343; Type A (ZFC)): is every regular `T₁` paracompact
`ω`-narrow paratopological group of countable `o`-tightness Lindelöf? -/
def At571RegularParacompactOmegaNarrowOTightParaLindelof : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    ParacompactSpace G → IsOmegaNarrowSubset (univ : Set G) → IsCountablyOTight G → LindelofSpace G

/-- Open Problem 5.7.3 (Sec. 5.7, p. 343; semitopological case; Type A (ZFC)): does every
Tychonoff semitopological group of countable pseudocharacter and countable cellularity admit a
coarser regular `T₁` second-countable topology? -/
def At573TychonoffSemiCountablePseudocharCccWeakerRegularSecondCountable : Prop :=
  ∀ (G : Type) [Group G] [t : TopologicalSpace G],
    IsSemitopologicalGroup G → T35Space G →
    topPseudocharacter G ≤ (ℵ₀ : Cardinal.{0}) → topCellularity G ≤ (ℵ₀ : Cardinal.{0}) →
    ∃ t' : TopologicalSpace G, t ≤ t' ∧
      @RegularSpace G t' ∧ @T1Space G t' ∧ @SecondCountableTopology G t'

/-- Open Problem 5.7.3 (Sec. 5.7, p. 343; paratopological case; Type A (ZFC)): does every
Tychonoff paratopological group of countable pseudocharacter and countable cellularity admit a
coarser regular `T₁` second-countable topology? -/
def At573TychonoffParaCountablePseudocharCccWeakerRegularSecondCountable : Prop :=
  ∀ (G : Type) [Group G] [t : TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G →
    topPseudocharacter G ≤ (ℵ₀ : Cardinal.{0}) → topCellularity G ≤ (ℵ₀ : Cardinal.{0}) →
    ∃ t' : TopologicalSpace G, t ≤ t' ∧
      @RegularSpace G t' ∧ @T1Space G t' ∧ @SecondCountableTopology G t'

/-- Open Problem 5.7.4 (Sec. 5.7, p. 343; semitopological case; Type A (ZFC)): is every
first-countable Tychonoff semitopological group that is an Arhangel'skii `p`-space a Moore space? -/
def At574FirstCountableSemiPSpaceIsMoore : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → FirstCountableTopology G →
    IsArhangelskiiPSpace G → IsMooreSpace G

/-- Open Problem 5.7.4 (Sec. 5.7, p. 343; paratopological case; Type A (ZFC)): is every
first-countable Tychonoff paratopological group that is an Arhangel'skii `p`-space a Moore space? -/
def At574FirstCountableParaPSpaceIsMoore : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → FirstCountableTopology G →
    IsArhangelskiiPSpace G → IsMooreSpace G

/-- Open Problem 5.7.6 (Sec. 5.7, p. 343; Hausdorff case; Type A (ZFC)): must every
Hausdorff paratopological group that is a rectifiable space be homeomorphic to a topological
group? -/
def At576HausdorffParaRectifiableHomeoGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → IsRectifiableSpace G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H),
      IsTopologicalGroup H ∧ T2Space H ∧ Nonempty (G ≃ₜ H)

/-- Open Problem 5.7.6 (Sec. 5.7, p. 343; Type A (ZFC)): must every regular `T₁`
(Tychonoff) paratopological group that is a rectifiable space be homeomorphic to a topological
group? -/
def At576RegularParaRectifiableHomeoGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → RegularSpace G → T1Space G → IsRectifiableSpace G →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H),
      IsTopologicalGroup H ∧ T2Space H ∧ Nonempty (G ≃ₜ H)

/-- Open Problem 5.7.7 (Sec. 5.7, p. 343; Type A (ZFC)): is every regular `T₁` rectifiable
space Tychonoff? -/
def At577RegularRectifiableSpaceTychonoff : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsRectifiableSpace X → T35Space X

/-- Open Problem 5.7.8 (Sec. 5.7, p. 343; submetrizability; Type A (ZFC)): is every regular
`T₁` rectifiable space of countable pseudocharacter submetrizable? -/
def At578RegularRectifiableCountablePseudocharSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsRectifiableSpace X →
    topPseudocharacter X ≤ (ℵ₀ : Cardinal.{0}) → SubmetrizableSpace X

/-- Open Problem 5.7.8 (Sec. 5.7, p. 343; Tychonoff; Type A (ZFC)): is every regular `T₁`
rectifiable space of countable pseudocharacter Tychonoff? -/
def At578RegularRectifiableCountablePseudocharTychonoff : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsRectifiableSpace X →
    topPseudocharacter X ≤ (ℵ₀ : Cardinal.{0}) → T35Space X

end TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

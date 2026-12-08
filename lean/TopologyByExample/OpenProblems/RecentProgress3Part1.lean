/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Open Problems from *Recent Progress in General Topology III*, Part 1

This module exhaustively formalizes the genuinely open pure-topology problems from Part 1
(pp. 1–450) of K. P. Hart, J. van Mill, and P. Simon (eds., 2014), *Recent Progress in General
Topology III*, across six surveys:

1. **A. V. Arhangel'skii and J. van Mill**, *Topological Homogeneity* (pp. 1–75): cardinal
   invariants and convergence in homogeneous compacta, Vietoris hyperspaces, Cartesian products
   and factors of homogeneous compacta, point-continuous twistability of `ℕ*`, power-homogeneous
   hereditarily/monotonically normal spaces, coset spaces of semitopological and left-topological
   groups, countably dense homogeneous (CDH) spaces, and uniquely homogeneous spaces.
2. **B. Cascales and J. Orihuela**, *A Biased View of Topology as a Tool in Functional Analysis*
   (pp. 100–172): pure compacta, `C(K)` renormings and Borel structures, `T₀(*)` separation,
   descriptive compacta, perfectly normal convex compacta, and infinite-dimensional compact convex
   sets in F-spaces.
3. **G. Debs**, *Descriptive Aspects of Rosenthal Compacta* (pp. 211–233): embeddings of `[0, ω₁]`
   into `B₂(2^ℕ)`, residuality of `G_δ`-points, canonical codings, analytic Rosenthal compacta,
   and the Marciszewski–Pol conjecture on `C_D(K)`.
4. **D. Dikranjan and M. Megrelishvili**, *Minimality Conditions in Topological Groups*
   (pp. 234–332): super-normal subgroups, precompactness of solvable/metabelian totally minimal
   groups, products of Raĭkov-complete minimal groups, M-compactness of geometric compacta and the
   Hilbert cube, `Iso(𝕌)`, affine groups, retracts of minimal locally compact and Lie groups,
   locally minimal and locally GTG groups, sequentially complete and countably compact minimal
   groups, quasi-convex null sequences, suitable and totally suitable sets, and minimal Hausdorff
   paratopological groups.
5. **A. Dow**, *Set-Theoretic Update on Topology* (pp. 333–362): sequential order of compact
   sequential spaces and consistent productivity of selective separability (`M`-separability).
6. **J. Dydak and A. Koyama**, *Topics in Dimension Theory* (pp. 363–400): classical,
   cohomological-free dimension problems on compact ANRs, cell-like images, Pasynkov–Toruńczyk
   maps, homeomorphism groups `H_∂(I^n)`, `C`-spaces versus weak infinite-dimensionality, Borst's
   transfinite dimension `dim_C ≤ Ind`, spheres in symmetric products of graphs, de Groot's
   compactness degree conjecture for `Z₃`, Borel `n`-point sets in the plane, and paracompact
   dimension triples `(ind, dim, Ind)`.

Out-of-scope chapters (fractals, coarse/large-scale geometry, Banach-space dynamical
representations), problems already formalized in earlier modules, and problems resolved in the
survey text or between 2014 and 2026 are excluded.

All entries are purely definitional (`def` / `abbrev`) with explicit standing hypotheses, no
unfinished proofs, and no custom axioms.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open scoped Cardinal

namespace TopologyByExample.OpenProblems.RecentProgress3Part1

universe u v

/-! ## Local Helper Abbreviations -/

/-- A topological space `X` is *power homogeneous* if some nonempty power `κ → X` is homogeneous. -/
abbrev IsPowerHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (κ : Type u), Nonempty κ ∧ IsHomogeneousSpace (κ → X)

/-- A space `X` is *point-continuously twistable* at `e : X` (Arhangel'skii–van Mill) if there is
a binary operation `m : X × X → X` with two-sided identity `e` that is jointly continuous at every
point `(e, x)` and `(x, e)`. -/
abbrev IsPointContinuouslyTwistableAt {X : Type u} [TopologicalSpace X] (e : X) : Prop :=
  ∃ m : X × X → X,
    (∀ x : X, m (e, x) = x ∧ m (x, e) = x) ∧
    ∀ x : X, ContinuousAt m (e, x) ∧ ContinuousAt m (x, e)

/-- A space `X` is of *point-countable type* if every point belongs to a compact subset admitting
a countable outer neighborhood base in `X`. -/
abbrev IsPointCountableType (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ (K : Set X) (B : ℕ → Set X),
    IsCompact K ∧ x ∈ K ∧ (∀ n, IsOpen (B n) ∧ K ⊆ B n) ∧
    ∀ U : Set X, IsOpen U → K ⊆ U → ∃ n, B n ⊆ U

/-- A space `X` is *strongly 2-homogeneous* if any ordered pair of distinct points can be carried
to any other ordered pair of distinct points by a self-homeomorphism. -/
abbrev IsStronglyTwoHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x₁ x₂ y₁ y₂ : X, x₁ ≠ x₂ → y₁ ≠ y₂ →
    ∃ h : X ≃ₜ X, h x₁ = y₁ ∧ h x₂ = y₂

/-- A space `X` is *uniquely homogeneous* if for all `x, y : X` there is a unique
self-homeomorphism sending `x` to `y`. -/
abbrev IsUniquelyHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x y : X, ∃! h : X ≃ₜ X, h x = y

/-- A group `G` with a topology is a *left-topological group* if every left translation is
continuous. -/
abbrev IsLeftTopologicalGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ g : G, Continuous (fun x : G => g * x)

/-- A space `X` is a *coset space* of a group `G` if it is homeomorphic to the left-coset quotient
`G / H` for some closed subgroup `H ≤ G`. -/
abbrev IsCosetSpaceOf (X : Type u) [TopologicalSpace X]
    (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (H : Subgroup G) (q : G → X),
    IsClosed (H : Set G) ∧ Topology.IsQuotientMap q ∧
    ∀ a b : G, q a = q b ↔ a⁻¹ * b ∈ H

/-- A subset `A ⊆ ℝ` is a *Bernstein set* if both `A` and `Aᶜ` meet every uncountable closed
subset of `ℝ`. -/
abbrev IsBernsteinReal (A : Set ℝ) : Prop :=
  ∀ F : Set ℝ, IsClosed F → ¬ F.Countable → (F ∩ A).Nonempty ∧ (F ∩ Aᶜ).Nonempty

/-- A subset `B ⊆ X` is *Borel* (belongs to the `σ`-algebra generated by open sets of `X`). -/
abbrev IsBorelSet {X : Type u} [TopologicalSpace X] (B : Set X) : Prop :=
  ∀ 𝒮 : Set (Set X), (∀ U, IsOpen U → U ∈ 𝒮) → (∀ A ∈ 𝒮, Aᶜ ∈ 𝒮) →
    (∀ f : ℕ → Set X, (∀ n, f n ∈ 𝒮) → (⋃ n, f n) ∈ 𝒮) → B ∈ 𝒮

/-- A subset `A ⊆ X` is *`F_σ`* (a countable union of closed subsets). -/
abbrev IsFSigma {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ A = ⋃ n, F n

/-- A subset `A ⊆ X` is *analytic* if it is empty or the continuous image of `ℕ → ℕ`. -/
abbrev IsAnalyticSet {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  A = ∅ ∨ ∃ f : (ℕ → ℕ) → X, Continuous f ∧ range f = A

/-- A function `f : P → ℝ` is of *Baire class 1* if it is a pointwise limit of continuous
functions. -/
abbrev IsBaireOneFun {P : Type u} [TopologicalSpace P] (f : P → ℝ) : Prop :=
  ∃ g : ℕ → C(P, ℝ), ∀ p : P, Tendsto (fun n => g n p) atTop (𝓝 (f p))

/-- A function `f : P → ℝ` is of *Baire class 2* if it is a pointwise limit of Baire-1
functions. -/
abbrev IsBaireTwoFun {P : Type u} [TopologicalSpace P] (f : P → ℝ) : Prop :=
  ∃ g : ℕ → (P → ℝ), (∀ n, IsBaireOneFun (g n)) ∧
    ∀ p : P, Tendsto (fun n => g n p) atTop (𝓝 (f p))

/-- The finite multiplicative Borel class `Π⁰_{n+1}` in a topological space `X`: `n = 0` is closed
sets, `n = 1` is `G_δ` sets, `n = 2` is `F_{σδ}` sets, and so on. -/
abbrev IsMultiplicativeBorelLe : ℕ → ∀ {X : Type u} [TopologicalSpace X], Set X → Prop
  | 0, _, _, A => IsClosed A
  | n + 1, X, _, A =>
      ∃ B : ℕ → Set X, (∀ k, IsMultiplicativeBorelLe n (B k)ᶜ) ∧ A = ⋂ k, B k

/-- A compact Hausdorff space `H` is an *analytic Rosenthal compactum* (Argyros–Dodos–Kanellopoulos
/ Debs) if it embeds as the limit set of an analytic subset of the canonical coding of some
separable Rosenthal compactum `K`. -/
abbrev IsAnalyticRosenthalCompact (H : Type) [TopologicalSpace H] : Prop :=
  CompactSpace H ∧ T2Space H ∧
  ∃ (K : Type) (_ : TopologicalSpace K) (f : ℕ → K) (Φ : Set (ℕ → ℕ)) (e : H → K),
    IsRosenthalCompact K ∧ Dense (range f) ∧ IsAnalyticSet Φ ∧ IsEmbedding e ∧
    (∀ σ ∈ Φ, StrictMono σ ∧ ∃ x : K, Tendsto (fun n => f (σ n)) atTop (𝓝 x)) ∧
    ∀ y : K, y ∈ range e ↔ ∃ σ ∈ Φ, Tendsto (fun n => f (σ n)) atTop (𝓝 y)

/-- A topological space `X` has the *`T₀(*)` separation property* (Orihuela–Smith–Troyanski) if
there exists a sequence `(𝒰_n)` of open families such that every pair of distinct points is
intersected by some member of some `𝒰_n` while no member of that `𝒰_n` contains both points. -/
abbrev HasTZeroStarSeparation (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ 𝒰 : ℕ → Set (Set X), (∀ n, ∀ U ∈ 𝒰 n, IsOpen U) ∧
    ∀ x y : X, x ≠ y → ∃ n,
      (∃ U ∈ 𝒰 n, x ∈ U ∨ y ∈ U) ∧ ∀ U ∈ 𝒰 n, ¬ (x ∈ U ∧ y ∈ U)

/-- A topological space `X` is *descriptive* (Raja) if it admits a `σ`-isolated network. -/
abbrev IsDescriptiveSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ N : ℕ → Set (Set X),
    (∀ n, ∀ A ∈ N n, ∀ x ∈ A, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      ∀ B ∈ N n, (U ∩ B).Nonempty → B = A) ∧
    ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ n, ∃ A ∈ N n, x ∈ A ∧ A ⊆ U

/-- A subset `K` of a real vector space `E` is *convex*. -/
abbrev IsConvexSet {E : Type u} [AddCommGroup E] [Module ℝ E] (K : Set E) : Prop :=
  ∀ x ∈ K, ∀ y ∈ K, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → (t • x + (1 - t) • y) ∈ K

/-- A real topological vector space `E` is *locally convex* if every open neighborhood of `0`
contains a convex open neighborhood of `0`. -/
abbrev IsLocallyConvexTVS (E : Type u) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] : Prop :=
  T2Space E ∧ Continuous (fun p : E × E => p.1 + p.2) ∧
  Continuous (fun p : ℝ × E => p.1 • p.2) ∧
  ∀ U : Set E, IsOpen U → (0 : E) ∈ U →
    ∃ V : Set E, IsOpen V ∧ (0 : E) ∈ V ∧ V ⊆ U ∧ IsConvexSet V

/-- Weak-* topology on the continuous dual `V →L[ℝ] ℝ` of a real topological vector space `V`. -/
noncomputable abbrev weakStarTop (V : Type u) [AddCommGroup V] [Module ℝ V]
    [TopologicalSpace V] : TopologicalSpace (V →L[ℝ] ℝ) :=
  ⨅ v : V, TopologicalSpace.induced (fun φ : V →L[ℝ] ℝ => φ v) inferInstance

/-- Pointwise convergence topology on `C(K, ℝ)`. -/
noncomputable abbrev pointwiseTopCK (K : Type u) [TopologicalSpace K] :
    TopologicalSpace C(K, ℝ) :=
  ⨅ x : K, TopologicalSpace.induced (fun f : C(K, ℝ) => f x) inferInstance

/-- `p : C(K, ℝ) → ℝ` is a norm equivalent to the supremum norm on `C(K, ℝ)`. -/
abbrev IsEquivNormCK {K : Type u} [TopologicalSpace K] (p : C(K, ℝ) → ℝ) : Prop :=
  p 0 = 0 ∧ (∀ f g : C(K, ℝ), p (f + g) ≤ p f + p g) ∧
  (∀ (c : ℝ) (f : C(K, ℝ)), p (c • f) = |c| * p f) ∧
  ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧
    (∀ (f : C(K, ℝ)) (x : K), c₁ * |f x| ≤ p f) ∧
    ∀ (f : C(K, ℝ)) (r : ℝ), 0 ≤ r → (∀ x : K, |f x| ≤ r) → p f ≤ c₂ * r

/-- `p : C(K, ℝ) → ℝ` is an equivalent strictly convex norm on `C(K, ℝ)`. -/
abbrev IsStrictlyConvexNormCK {K : Type u} [TopologicalSpace K] (p : C(K, ℝ) → ℝ) : Prop :=
  IsEquivNormCK p ∧ ∀ f g : C(K, ℝ), p f = 1 → p g = 1 → p (f + g) = 2 → f = g

/-- `p : C(K, ℝ) → ℝ` is an equivalent locally uniformly rotund (LUR) norm on `C(K, ℝ)`. -/
abbrev IsLurNormCK {K : Type u} [TopologicalSpace K] (p : C(K, ℝ) → ℝ) : Prop :=
  IsEquivNormCK p ∧ ∀ (f : C(K, ℝ)) (s : ℕ → C(K, ℝ)),
    p f = 1 → (∀ n, p (s n) = 1) →
    Tendsto (fun n => p (f + s n)) atTop (𝓝 2) →
    Tendsto (fun n => p (f - s n)) atTop (𝓝 0)

/-- `p : C(K, ℝ) → ℝ` is an equivalent Fréchet-differentiable norm on `C(K, ℝ)`. -/
abbrev IsFrechetDiffNormCK {K : Type u} [TopologicalSpace K] (p : C(K, ℝ) → ℝ) : Prop :=
  IsEquivNormCK p ∧ ∀ f : C(K, ℝ), f ≠ 0 →
    ∃ φ : C(K, ℝ) →L[ℝ] ℝ, ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
      ∀ h : C(K, ℝ), (∀ x : K, |h x| < δ) →
        |p (f + h) - p f - φ h| ≤ ε * p h

/-- `p : (V →L[ℝ] ℝ) → ℝ` is a weak*-lower-semicontinuous (dual) strictly convex norm equivalent
to the dual norm on `V*`. -/
abbrev IsDualStrictlyConvexNorm {V : Type u} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (p : (V →L[ℝ] ℝ) → ℝ) : Prop :=
  p 0 = 0 ∧ (∀ φ ψ, p (φ + ψ) ≤ p φ + p ψ) ∧
  (∀ (c : ℝ) (φ : V →L[ℝ] ℝ), p (c • φ) = |c| * p φ) ∧
  (∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧
    ∀ φ : V →L[ℝ] ℝ, c₁ * ‖φ‖ ≤ p φ ∧ p φ ≤ c₂ * ‖φ‖) ∧
  (∀ r : ℝ, @IsClosed (V →L[ℝ] ℝ) (weakStarTop V) {φ | p φ ≤ r}) ∧
  ∀ φ ψ : V →L[ℝ] ℝ, p φ = 1 → p ψ = 1 → p (φ + ψ) = 2 → φ = ψ

/-- Commutator subgroup `[A, B]` generated by commutators `a * b * a⁻¹ * b⁻¹`. -/
abbrev commutatorSubgroup {G : Type u} [Group G] (A B : Set G) : Set G :=
  (Subgroup.closure {g : G | ∃ a ∈ A, ∃ b ∈ B, g = a * b * a⁻¹ * b⁻¹} : Set G)

/-- The `n`-th term of the lower central series of a group `G`. -/
abbrev lowerCentralSeries : ℕ → ∀ (G : Type u) [Group G], Set G
  | 0, G, _ => (univ : Set G)
  | n + 1, G, _ => commutatorSubgroup (univ : Set G) (lowerCentralSeries n G)

/-- A group `G` is *nilpotent* if some term of its lower central series is trivial. -/
abbrev IsNilpotentGroup (G : Type u) [Group G] : Prop :=
  ∃ n : ℕ, lowerCentralSeries n G = {(1 : G)}

/-- The `n`-th term of the derived series of a group `G`. -/
abbrev derivedSeriesSet : ℕ → ∀ (G : Type u) [Group G], Set G
  | 0, G, _ => (univ : Set G)
  | n + 1, G, _ => commutatorSubgroup (derivedSeriesSet n G) (derivedSeriesSet n G)

/-- A group `G` is *solvable* if some term of its derived series is trivial. -/
abbrev IsSolvableGroup (G : Type u) [Group G] : Prop :=
  ∃ n : ℕ, derivedSeriesSet n G = {(1 : G)}

/-- A group `G` is *metabelian* if its second derived subgroup is trivial. -/
abbrev IsMetabelianGroup (G : Type u) [Group G] : Prop :=
  derivedSeriesSet 2 G = {(1 : G)}

/-- A subgroup `H ≤ G` is *super-normal* (Dikranjan–Megrelishvili) if `H · C_G(H) = G`. -/
abbrev IsSuperNormalSubgroup {G : Type u} [Group G] (H : Subgroup G) : Prop :=
  ∀ g : G, ∃ h ∈ H, ∃ c : G, (∀ x ∈ H, c * x = x * c) ∧ g = h * c

/-- A subgroup `H ≤ G` is *totally dense* if `H ∩ N` is dense in `N` for every closed normal
subgroup `N ≤ G`. -/
abbrev IsTotallyDenseSubgroup {G : Type u} [Group G] [TopologicalSpace G]
    (H : Subgroup G) : Prop :=
  ∀ N : Subgroup G, N.Normal → IsClosed (N : Set G) →
    (N : Set G) ⊆ closure ((H : Set G) ∩ (N : Set G))

/-- A Hausdorff topological group `G` is *sequentially complete* if every two-sided Cauchy sequence
in `G` converges in `G`. -/
abbrev IsSequentiallyCompleteGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∀ s : ℕ → G,
    (∀ U : Set G, IsOpen U → (1 : G) ∈ U →
      ∃ N : ℕ, ∀ m ≥ N, ∀ n ≥ N, (s m)⁻¹ * s n ∈ U ∧ s m * (s n)⁻¹ ∈ U) →
    ∃ x : G, Tendsto s atTop (𝓝 x)

/-- A topological group `G` has *no small subgroups (NSS)* if some neighborhood of `1` contains
only the trivial subgroup. -/
abbrev IsNssGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧ ∀ H : Subgroup G, (H : Set G) ⊆ U → (H : Set G) = {1}

/-- A topological group `G` is *locally precompact* if `1` has a neighborhood covered by finitely
many translates of every neighborhood of `1`. -/
abbrev IsLocallyPrecompactGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧
  ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧
    ∀ U : Set G, IsOpen U → (1 : G) ∈ U → ∃ F : Finset G, V ⊆ ⋃ g ∈ F, (fun x => g * x) '' U

/-- A topological group `G` is a *topological group retract* of `H`. -/
abbrev IsGroupRetractOf (G : Type u) [Group G] [TopologicalSpace G]
    (H : Type u) [Group H] [TopologicalSpace H] : Prop :=
  ∃ (i : G →* H) (r : H →* G), IsEmbedding i ∧ Continuous r ∧ ∀ g : G, r (i g) = g

/-- A compact Hausdorff space `K` is *M-compact* if its homeomorphism group `Homeo(K)` (with the
compact-open topology) is a minimal topological group. -/
abbrev IsMCompact (K : Type) [TopologicalSpace K] : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (e : G ≃ₜ {h : C(K, K) // Bijective h}),
    IsTopologicalGroup G →
    (∀ x : K, (e 1).val x = x) →
    (∀ a b : G, ∀ x : K, (e (a * b)).val x = (e a).val ((e b).val x)) →
    IsMinimalGroup G

/-- A compact Hausdorff space `K` has *locally minimal `Homeo(K)`* (compact-open topology). -/
abbrev IsHomeoGroupLocallyMinimal (K : Type) [TopologicalSpace K] : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (e : G ≃ₜ {h : C(K, K) // Bijective h}),
    IsTopologicalGroup G →
    (∀ x : K, (e 1).val x = x) →
    (∀ a b : G, ∀ x : K, (e (a * b)).val x = (e a).val ((e b).val x)) →
    IsLocallyMinimalGroup G

/-- A metric space `U` is the *Urysohn universal separable metric space* `𝕌`. -/
abbrev IsUrysohnUniversalSpace (U : Type) [MetricSpace U] : Prop :=
  CompleteSpace U ∧ SeparableSpace U ∧
  (∀ (F : Finset U) (f : F → U),
    (∀ a b : F, dist (f a) (f b) = dist a.val b.val) →
    ∃ φ : U → U, Bijective φ ∧ Isometry φ ∧ ∀ a : F, φ a.val = f a) ∧
  ∀ (M : Type) [MetricSpace M], Finite M → ∃ e : M → U, Isometry e

/-- A symmetric identity neighborhood `U` in an abelian group `G` is a *GTG set* (group topology
generating set, Außenhofer–Chasco–Dikranjan–Domínguez) if the sets
`(1/m) U = {x | ∀ 1 ≤ k ≤ m, x^k ∈ U}` form a neighborhood base at `1` for a group topology. -/
abbrev IsGtgSet {G : Type u} [CommGroup G] (U : Set G) : Prop :=
  (1 : G) ∈ U ∧ (∀ x ∈ U, x⁻¹ ∈ U) ∧
  ∀ m : ℕ, 1 ≤ m → ∃ n : ℕ, 1 ≤ n ∧
    ∀ x y : G, (∀ k : ℕ, 1 ≤ k → k ≤ n → x ^ k ∈ U) →
      (∀ k : ℕ, 1 ≤ k → k ≤ n → y ^ k ∈ U) →
      ∀ k : ℕ, 1 ≤ k → k ≤ m → (x * y) ^ k ∈ U

/-- An abelian topological group `G` is *locally GTG* if it has a neighborhood base at `1`
consisting of GTG sets. -/
abbrev IsLocallyGtgGroup (G : Type u) [CommGroup G] [TopologicalSpace G] : Prop :=
  ∀ W : Set G, IsOpen W → (1 : G) ∈ W →
    ∃ U : Set G, U ∈ 𝓝 (1 : G) ∧ U ⊆ W ∧ IsGtgSet U

/-- `G` is algebraically isomorphic to the countable direct sum `⨁_{n : ℕ} ℤ/mℤ`. -/
abbrev IsCountableCyclicDirectSum (m : ℕ) (G : Type) [CommGroup G] : Prop :=
  ∃ φ : G →* (ℕ → Circle), Injective φ ∧
    range φ = {f : ℕ → Circle | (∀ i, f i ^ m = 1) ∧ {i : ℕ | f i ≠ 1}.Finite}

/-- A subset `S` of a Hausdorff abelian topological group `G` is *quasi-convex* if every point
outside `S` is separated from `S` by a continuous character with nonnegative real part on `S`. -/
abbrev IsQuasiConvexSet {G : Type u} [CommGroup G] [TopologicalSpace G] (S : Set G) : Prop :=
  ∀ x : G, x ∉ S → ∃ χ : G →* Circle, Continuous χ ∧
    (∀ s ∈ S, (0 : ℝ) ≤ ((χ s : ℂ)).re) ∧ ((χ x : ℂ)).re < 0

/-- A subset `A` of a topological space `X` is *sequentially open* if every sequence converging to
a point of `A` is eventually in `A`. -/
abbrev IsSequentiallyOpen {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∀ (s : ℕ → X) (x : X), x ∈ A → Tendsto s atTop (𝓝 x) → ∃ N : ℕ, ∀ n ≥ N, s n ∈ A

/-- A subset `S ⊆ G` of a topological group is *suitable* (Hofmann–Morris) if `1 ∉ S`, `S` is
discrete and closed in `G \ {1}`, and `⟨S⟩` is dense in `G`. -/
abbrev IsSuitableSet {G : Type u} [Group G] [TopologicalSpace G] (S : Set G) : Prop :=
  (1 : G) ∉ S ∧ IsDiscrete S ∧ closure S ⊆ insert 1 S ∧
  Dense (Subgroup.closure S : Set G)

/-- A subset `S ⊆ G` of a topological group is *totally suitable* if it is suitable and generates a
totally dense subgroup of `G`. -/
abbrev IsTotallySuitableSet {G : Type u} [Group G] [TopologicalSpace G] (S : Set G) : Prop :=
  IsSuitableSet S ∧ IsTotallyDenseSubgroup (Subgroup.closure S)

/-- A type `α` has *non-measurable cardinality* (admits no `σ`-complete free ultrafilter). -/
abbrev IsNonMeasurableType (α : Type u) : Prop :=
  ∀ U : Ultrafilter α, (∀ x : α, U ≠ pure x) →
    ∃ A : ℕ → Set α, (∀ n, A n ∈ U) ∧ (⋂ n, A n) ∉ U

/-- A topological group `G` is *totally disconnected* in the quasi-component sense (`q(G) = {1}`,
equivalently clopen subsets separate points). -/
abbrev HasTrivialQuasiComponent (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ⋂₀ {C : Set G | IsClopen C ∧ (1 : G) ∈ C} = {(1 : G)}

/-- A compact metrizable space `X` is a *compact ANR* if it is a neighborhood retract of every
metrizable space containing it. -/
abbrev IsCompactAnr (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ MetrizableSpace X ∧
  ∀ (M : Type) [TopologicalSpace M] (e : X → M),
    MetrizableSpace M → IsEmbedding e →
    ∃ (U : Set M) (r : U → X), IsOpen U ∧ range e ⊆ U ∧ Continuous r ∧
      ∀ (u : U) (x : X), u.val = e x → r u = x

/-- A metrizable space `X` is an *absolute retract (AR)* for metrizable spaces if it is a retract
of every metrizable space in which it embeds as a closed subspace. -/
abbrev IsMetrizableAr (X : Type) [TopologicalSpace X] : Prop :=
  MetrizableSpace X ∧
  ∀ (M : Type) [TopologicalSpace M] (e : X → M),
    MetrizableSpace M → IsClosedEmbedding e →
    ∃ r : M → X, Continuous r ∧ ∀ x : X, r (e x) = x

/-- A continuous surjection `f : X → Y` between compact metrizable spaces is *cell-like* if every
fiber embeds into `[0, 1]^ℕ` with arbitrarily small contractible open neighborhoods. -/
abbrev IsCellLikeMap {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧
  ∀ y : Y, ∃ e : (f ⁻¹' {y} : Set X) → (ℕ → unitInterval), IsEmbedding e ∧
    ∀ U : Set (ℕ → unitInterval), IsOpen U → range e ⊆ U →
      ∃ (V : Set (ℕ → unitInterval)) (x₀ : ℕ → unitInterval)
        (H : V × unitInterval → (ℕ → unitInterval)),
        IsOpen V ∧ range e ⊆ V ∧ V ⊆ U ∧ Continuous H ∧
        (∀ v : V, H (v, 0) = v.val ∧ H (v, 1) = x₀) ∧
        ∀ (v : V) (t : unitInterval), H (v, t) ∈ U

/-- A topological space `X` is a *`C`-space* (Haver / Addis–Gresham) if for every sequence of open
covers `(𝒰_n)` there exist pairwise disjoint open collections `(𝒱_n)` refining `(𝒰_n)` whose union
covers `X`. -/
abbrev IsCSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ) →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰 n, V ⊆ U) ∧ (𝒱 n).PairwiseDisjoint id) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- Small inductive compactness degree `cmp(X) ≤ n` (de Groot–Nishiura): `cmp(X) = -1` iff `X` is
compact, and `cmp(X) ≤ n` iff every point has arbitrarily small open neighborhoods with frontier
having `cmp ≤ n - 1`. -/
abbrev SmallInductiveCompactnessDegreeLe : ℕ → ∀ (X : Type u) [TopologicalSpace X], Prop
  | 0, X, _ => ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)
  | n + 1, X, _ => ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ SmallInductiveCompactnessDegreeLe n (frontier V)

/-- A subspace `S ⊆ X` has transfinite large inductive dimension `Ind(S) ≤ α`. -/
abbrev SubspaceTransfiniteLargeIndLe {X : Type} [TopologicalSpace X]
    (α : Ordinal.{0}) (S : Set X) : Prop :=
  ∀ 𝒜 : Ordinal.{0} → Set (Set X),
    (∀ T : Set X, LargeInductiveDimLe 0 T → T ∈ 𝒜 0) →
    (∀ β : Ordinal.{0}, ∀ T : Set X,
      (∀ F U : Set T, IsClosed F → IsOpen U → F ⊆ U →
        ∃ V : Set T, IsOpen V ∧ F ⊆ V ∧ V ⊆ U ∧
          ∃ γ < β, (Subtype.val : T → X) '' frontier V ∈ 𝒜 γ) →
      T ∈ 𝒜 β) →
    S ∈ 𝒜 α

/-- A finite list `σ` of finite open covers of `X` is *`C`-essential* (in Borst's `M_C(X)`) if no
sequence of pairwise disjoint open refinements of the covers in `σ` covers `X`. -/
abbrev IsBorstCEssential {X : Type} [TopologicalSpace X] (σ : List (Finset (Set X))) : Prop :=
  (∀ 𝒰 ∈ σ, (∀ U ∈ 𝒰, IsOpen U) ∧ (⋃ U ∈ 𝒰, U) = univ) ∧
  ¬ ∃ 𝒱 : List (Set (Set X)),
    List.Forall₂
      (fun 𝒰 W => (∀ V ∈ W, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ W.PairwiseDisjoint id) σ 𝒱 ∧
    (⋃ W ∈ 𝒱, ⋃₀ W) = univ

/-- Borst's transfinite covering dimension satisfies `dim_C(X) ≤ α` (`Ord(M_C(X)) ≤ α`). -/
abbrev BorstTransfiniteDimCLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ R : Ordinal.{0} → Set (List (Finset (Set X))),
    (∀ β : Ordinal.{0}, ∀ σ : List (Finset (Set X)),
      (∀ 𝒰 : Finset (Set X), IsBorstCEssential (𝒰 :: σ) → ∃ γ < β, (𝒰 :: σ) ∈ R γ) →
      σ ∈ R β) →
    ([] : List (Finset (Set X))) ∈ R α

/-- A compact Hausdorff space `K` is a *finite topological graph* if it is a finite union of
vertices and embedded arcs meeting pairwise only at their endpoints. -/
abbrev IsFiniteTopologicalGraph (K : Type) [TopologicalSpace K] : Prop :=
  CompactSpace K ∧ T2Space K ∧
  ∃ (V : Finset K) (m : ℕ) (e : Fin m → unitInterval → K),
    (∀ i, IsEmbedding (e i)) ∧
    ((V : Set K) ∪ ⋃ i, range (e i) = univ) ∧
    ∀ i j : Fin m, i ≠ j → ∀ s t : unitInterval,
      e i s = e j t → (s = 0 ∨ s = 1) ∧ (t = 0 ∨ t = 1)

/-! ## Section 1: Topological Homogeneity (Arhangel'skii & van Mill, pp. 1–75) -/

/-- Under Martin's Axiom, is every homogeneous compact Hausdorff space of countable tightness
Fréchet–Urysohn? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill),
after Theorem 3.9, p. 15; Type B (Conditional)]. -/
def MaHomogeneousCompactCountablyTightIsFrechet : Prop :=
  MartinsAxiom →
    ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X → T2Space X → IsHomogeneousSpace X → CountablyTightSpace X →
      FrechetUrysohnSpace X

/-- Is every homogeneous compact Hausdorff sequential space Fréchet–Urysohn in ZFC?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), after Theorem 3.9,
p. 15; Type A (ZFC)]. -/
def HomogeneousCompactSequentialIsFrechetZfc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsHomogeneousSpace X → SequentialSpace X →
    FrechetUrysohnSpace X

/-- Problem 3.11: is every homogeneous compact Hausdorff hereditarily separable space
first-countable in ZFC? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 3.11, p. 15; Type A (ZFC)]. -/
def HomogeneousCompactHereditarilySeparableFirstCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsHomogeneousSpace X → HereditarilySeparableSpace X →
    FirstCountableTopology X

/-- Problem 3.12: is every homogeneous compact Hausdorff hereditarily separable space perfectly
normal in ZFC? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill),
Problem 3.12, p. 15; Type A (ZFC)]. -/
def HomogeneousCompactHereditarilySeparablePerfectlyNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsHomogeneousSpace X → HereditarilySeparableSpace X →
    PerfectlyNormalSpace X

/-- Problem 3.13: does every infinite homogeneous compact Hausdorff space of weight at most `𝔠`
contain a nontrivial convergent sequence? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 3.13, p. 15; Type A (ZFC)]. -/
def HomogeneousCompactWeightLeCConvergentSequence : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X → IsHomogeneousSpace X →
    topWeight X ≤ Cardinal.continuum.{0} → HasNontrivialConvergentSequence X

/-- Problem 3.14: does every infinite homogeneous compact Hausdorff space contain an infinite
homogeneous compact subspace of weight at most `𝔠`? [hart-van-mill-simon-2014-recent-progress-iii,
Ch. 1 (Arhangel'skii–van Mill), Problem 3.14, p. 15; Type A (ZFC)]. -/
def HomogeneousCompactContainsSubspaceWeightLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X → IsHomogeneousSpace X →
    ∃ Y : Set X, Y.Infinite ∧ IsCompact Y ∧ IsHomogeneousSpace Y ∧
      topWeight Y ≤ Cardinal.continuum.{0}

/-- Problem 3.15: does every infinite homogeneous compact Hausdorff space contain an infinite
homogeneous compact subspace of cardinality at most `𝔠`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 3.15,
p. 15; Type A (ZFC)]. -/
def HomogeneousCompactContainsSubspaceCardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X → IsHomogeneousSpace X →
    ∃ Y : Set X, Y.Infinite ∧ IsCompact Y ∧ IsHomogeneousSpace Y ∧
      #Y ≤ Cardinal.continuum.{0}

/-- Does every infinite homogeneous compact Hausdorff space of countable tightness contain a
nontrivial convergent sequence in ZFC? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), p. 15; Type A (ZFC)]. -/
def HomogeneousCompactCountablyTightConvergentSequence : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X → IsHomogeneousSpace X → CountablyTightSpace X →
    HasNontrivialConvergentSequence X

/-- Problem 3.16: is the Vietoris hyperspace `Exp(DoubleArrow)` of nonempty closed subsets of the
double arrow space homogeneous? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 3.16, p. 16; Type A (ZFC)]. -/
def VietorisDoubleArrowIsHomogeneous : Prop :=
  IsHomogeneousSpace (VietorisHyperspace TopologyByExample.DoubleArrow)

/-- Problem 3.17: if `X` is a compact Hausdorff space whose Vietoris hyperspace `Exp(X)` is
homogeneous, must the cellularity `c(X)` be at most `𝔠`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 3.17,
p. 16; Type A (ZFC)]. -/
def HomogeneousVietorisCompactCellularityLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsHomogeneousSpace (VietorisHyperspace X) →
    topCellularity X ≤ Cardinal.continuum.{0}

/-- Problem 4.1: for every infinite cardinal `τ`, does there exist a zero-dimensional homogeneous
compact Hausdorff space `B(τ)` whose product with every nonempty zero-dimensional compactum of
weight `≤ τ` is homogeneous? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 4.1, p. 16; Type A (ZFC)]. -/
def ZeroDimHomogeneousCompactUniversalProductFactor : Prop :=
  ∀ τ : Cardinal.{0}, ℵ₀ ≤ τ →
    ∃ (B : Type) (_ : TopologicalSpace B),
      Nonempty B ∧ CompactSpace B ∧ T2Space B ∧ ZeroDimensionalSpace B ∧ IsHomogeneousSpace B ∧
      ∀ (Y : Type) [TopologicalSpace Y],
        Nonempty Y → CompactSpace Y → T2Space Y → ZeroDimensionalSpace Y → topWeight Y ≤ τ →
        IsHomogeneousSpace (B × Y)

/-- Problem 4.1 (`τ = ℵ₁` case): does there exist a zero-dimensional homogeneous compact Hausdorff
space `B` whose product with every nonempty zero-dimensional compactum of weight `≤ ℵ₁` is
homogeneous? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill),
Problem 4.1, p. 16; Type A (ZFC)]. -/
def ZeroDimHomogeneousCompactUniversalProductFactorAlephOne : Prop :=
  ∃ (B : Type) (_ : TopologicalSpace B),
    Nonempty B ∧ CompactSpace B ∧ T2Space B ∧ ZeroDimensionalSpace B ∧ IsHomogeneousSpace B ∧
    ∀ (Y : Type) [TopologicalSpace Y],
      Nonempty Y → CompactSpace Y → T2Space Y → ZeroDimensionalSpace Y →
      topWeight Y ≤ (Cardinal.aleph 1 : Cardinal.{0}) →
      IsHomogeneousSpace (B × Y)

/-- Problem 4.2: for every uncountable discrete space `κ`, does there exist a nonempty compact
Hausdorff space `Y` such that `A(κ) × Y` is homogeneous?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 4.2,
p. 17; Type A (ZFC)]. -/
def AlexandroffCompactificationUncountableProductHomogeneous : Prop :=
  ∀ (κ : Type) [TopologicalSpace κ], DiscreteTopology κ → ¬ Countable κ →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (OnePoint κ × Y)

/-- Problem 4.2 (van Douwen connection, `τ > 𝔠`): does there exist a discrete space `κ` of
cardinality strictly greater than `𝔠` and a nonempty compact Hausdorff space `Y` such that
`A(κ) × Y` is homogeneous? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 4.2, p. 17; Type A (ZFC)]. -/
def AlexandroffAboveContinuumProductHomogeneous : Prop :=
  ∃ (κ : Type) (_ : TopologicalSpace κ) (Y : Type) (_ : TopologicalSpace Y),
    DiscreteTopology κ ∧ Cardinal.continuum.{0} < #κ ∧
    Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (OnePoint κ × Y)

/-- Problem 4.3: do there exist an infinite extremally disconnected compact Hausdorff space `X`
and a nonempty compact Hausdorff space `Y` such that `X × Y` is homogeneous?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 4.3,
p. 17; Type A (ZFC)]. -/
def ExtremallyDisconnectedCompactFactorOfHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (Y : Type) (_ : TopologicalSpace Y),
    Infinite X ∧ CompactSpace X ∧ T2Space X ∧ ExtremallyDisconnected X ∧
    Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (X × Y)

/-- Problem 4.4: does there exist a nonempty compact Hausdorff space `Y` such that `βℕ × Y` is
homogeneous? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill),
Problem 4.4, p. 17; Type A (ZFC)]. -/
def BetaNatFactorOfHomogeneousCompact : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (Ultrafilter ℕ × Y)

/-- Problem 4.5: does there exist a nonempty compact Hausdorff space `Y` such that `ℕ* × Y` is
homogeneous? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill),
Problem 4.5, p. 17; Type A (ZFC)]. -/
def BetaNatRemainderFactorOfHomogeneousCompact : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (BetaNatRemainder × Y)

/-- After Theorem 4.6: in ZFC (without CH), is `ℕ* × Y` non-homogeneous for every nonempty
compact Hausdorff space `Y` with countable cellularity?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), after Theorem 4.6,
p. 18; Type A (ZFC)]. -/
def BetaNatRemainderTimesCccCompactNonHomogeneousZfc : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    Nonempty Y → CompactSpace Y → T2Space Y → topCellularity Y ≤ ℵ₀ →
    ¬ IsHomogeneousSpace (BetaNatRemainder × Y)

/-- Problem 4.7: for every Peano continuum `Y`, does there exist a nonempty compact Hausdorff space
`Z` such that `Y × Z` is homogeneous? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 4.7, p. 18; Type A (ZFC)]. -/
def PeanoContinuumFactorOfHomogeneousCompact : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], IsPeanoContinuum Y →
    ∃ (Z : Type) (_ : TopologicalSpace Z),
      Nonempty Z ∧ CompactSpace Z ∧ T2Space Z ∧ IsHomogeneousSpace (Y × Z)

/-- Problem 6.6: for a discrete space `κ` with `#κ > 𝔠`, can `A(κ)` embed as a closed subspace of
a compact Hausdorff space `X` of countable tightness that is homogeneous at all points of `A(κ)`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 6.6,
p. 28; Type A (ZFC)]. -/
def AlexandroffAboveContinuumClosedHomogeneousAtPointsCountablyTight : Prop :=
  ∃ (κ : Type) (_ : TopologicalSpace κ) (X : Type) (_ : TopologicalSpace X) (e : OnePoint κ → X),
    DiscreteTopology κ ∧ Cardinal.continuum.{0} < #κ ∧
    CompactSpace X ∧ T2Space X ∧ CountablyTightSpace X ∧ IsClosedEmbedding e ∧
    ∀ a b : OnePoint κ, ∃ h : X ≃ₜ X, h (e a) = e b

/-- Problem 6.15: for every nonempty zero-dimensional compact Hausdorff space `Y`, does there exist
a nonempty zero-dimensional compact Hausdorff space `Z` such that `Y × Z` is homogeneous?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 6.15,
p. 30; Type A (ZFC)]. -/
def EveryZeroDimCompactFactorOfHomogeneousWithZeroDimCompact : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    Nonempty Y → CompactSpace Y → T2Space Y → ZeroDimensionalSpace Y →
    ∃ (Z : Type) (_ : TopologicalSpace Z),
      Nonempty Z ∧ CompactSpace Z ∧ T2Space Z ∧ ZeroDimensionalSpace Z ∧
      IsHomogeneousSpace (Y × Z)

/-- Problem 9.5: is `ℕ*` point-continuously twistable at some point in ZFC?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 9.5,
p. 39; Type A (ZFC)]. -/
def BetaNatRemainderPointContinuouslyTwistableZfc : Prop :=
  ∃ e : BetaNatRemainder, IsPointContinuouslyTwistableAt e

/-- Problem 9.9: in ZFC (without CH), if a Hausdorff space `X` contains an open subspace
homeomorphic to `ℕ*`, must `X` fail to be power-homogeneous?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 9.9,
p. 39; Type A (ZFC)]. -/
def BetaNatRemainderOpenSubspaceNotPowerHomogeneousZfc : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X →
    (∃ (U : Set X), IsOpen U ∧ Nonempty (U ≃ₜ BetaNatRemainder)) →
    ¬ IsPowerHomogeneous X

/-- Problem 10.4 (power-homogeneous): is every power-homogeneous hereditarily normal compact
Hausdorff space first-countable? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 10.4, p. 40; Type A (ZFC)]. -/
def PowerHomogeneousHereditarilyNormalCompactFirstCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → CompletelyNormalSpace X → IsPowerHomogeneous X →
    FirstCountableTopology X

/-- Problem 10.4 (homogeneous): is every homogeneous hereditarily normal compact Hausdorff space
first-countable? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill),
Problem 10.4, p. 40; Type A (ZFC)]. -/
def HomogeneousHereditarilyNormalCompactFirstCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → CompletelyNormalSpace X → IsHomogeneousSpace X →
    FirstCountableTopology X

/-- Problem 10.9: is every monotonically normal power-homogeneous Hausdorff space of
point-countable type first-countable? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 10.9, p. 41; Type A (ZFC)]. -/
def MonotonicallyNormalPowerHomogeneousPointCountableTypeFirstCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → IsMonotonicallyNormal X → IsPowerHomogeneous X → IsPointCountableType X →
    FirstCountableTopology X

/-- Problem 10.10: does there exist a nonempty compact Hausdorff space `Y` such that
`(ω₁ + 1) × Y` is homogeneous? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 10.10, p. 41; Type A (ZFC)]. -/
def OmegaOnePlusOneFactorOfHomogeneousCompact : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧
    IsHomogeneousSpace (OnePoint TopologyByExample.OmegaOne × Y)

/-- Problem 13.13 (semitopological): is every homogeneous Tychonoff space homeomorphic to a coset
space of a Hausdorff semitopological group by a closed subgroup?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 13.13,
p. 51; Type A (ZFC)]. -/
def HomogeneousTychonoffCosetOfSemitopologicalGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsHomogeneousSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      T2Space G ∧ IsSemitopologicalGroup G ∧ IsCosetSpaceOf X G

/-- Problem 13.13 (left-topological): is every homogeneous Tychonoff space homeomorphic to a coset
space of a Hausdorff left-topological group by a closed subgroup?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 13.13,
p. 51; Type A (ZFC)]. -/
def HomogeneousTychonoffCosetOfLeftTopologicalGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → IsHomogeneousSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      T2Space G ∧ IsLeftTopologicalGroup G ∧ IsCosetSpaceOf X G

/-- Hrušák–Zamora-Avilés question in ZFC: does there exist in ZFC a non-`G_δ` subset
`X ⊆ {0, 1}^ℕ` whose countable power `X^ℕ` is countably dense homogeneous?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), p. 53;
Type A (ZFC)]. -/
def ZfcNonGDeltaCantorSubsetCountablePowerCdh : Prop :=
  ∃ X : Set (ℕ → Bool), ¬ IsGδ X ∧ IsCountablyDenseHomogeneous (ℕ → X)

/-- Problem 14.10: does there exist a separable metrizable connected CDH space that is not strongly
2-homogeneous? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill),
Problem 14.10, p. 57; Type A (ZFC)]. -/
def SeparableMetrizableConnectedCdhNotStronglyTwoHomogeneous : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SeparableSpace X ∧ MetrizableSpace X ∧ ConnectedSpace X ∧
    IsCountablyDenseHomogeneous X ∧ ¬ IsStronglyTwoHomogeneous X

/-- Problem 15.2: does there exist in ZFC a countably dense homogeneous Bernstein subset of `ℝ`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 15.2,
p. 59; Type A (ZFC)]. -/
def ZfcCdhBernsteinSubspaceReal : Prop :=
  ∃ B : Set ℝ, IsBernsteinReal B ∧ IsCountablyDenseHomogeneous B

/-- Problem 15.6: does there exist in ZFC a non-metrizable compact Hausdorff CDH space?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 15.6,
p. 60; Type A (ZFC)]. -/
def ZfcCompactCdhNonMetrizable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ IsCountablyDenseHomogeneous X ∧ ¬ MetrizableSpace X

/-- Problem 15.7: under CH, if `X` is a compact Hausdorff space whose square `X × X` is CDH, must
`X` have countable weight? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 15.7, p. 60; Type B (Conditional)]. -/
def ChCompactSquareCdhSecondCountable : Prop :=
  Cardinal.continuum.{0} = ℵ₁ →
    ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X → T2Space X → IsCountablyDenseHomogeneous (X × X) →
      SecondCountableTopology X

/-- Section 16 (Polish spaces): does there exist a Polish space `X` whose countable dense subsets
form `α` orbits under `Homeo(X)` with `ℵ₁ ≤ α < 𝔠`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Sec. 16, p. 61;
Type C (Consistency)]. -/
def PolishSpaceIntermediateCountableDenseTypes : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (α : Type) (D : α → Set X),
    PolishSpace X ∧
    (Cardinal.aleph 1 : Cardinal.{0}) ≤ #α ∧ #α < Cardinal.continuum.{0} ∧
    (∀ i, (D i).Countable ∧ Dense (D i)) ∧
    (∀ i j, i ≠ j → ∀ h : X ≃ₜ X, h '' D i ≠ D j) ∧
    ∀ E : Set X, E.Countable → Dense E → ∃ (i : α) (h : X ≃ₜ X), h '' D i = E

/-- Section 16 (locally compact spaces): does there exist a locally compact separable metrizable
space `X` whose countable dense subsets form `α` orbits under `Homeo(X)` with `ℵ₁ ≤ α < 𝔠`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Sec. 16, p. 61;
Type C (Consistency)]. -/
def LocallyCompactMetricIntermediateCountableDenseTypes : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (α : Type) (D : α → Set X),
    LocallyCompactSpace X ∧ SeparableSpace X ∧ MetrizableSpace X ∧
    (Cardinal.aleph 1 : Cardinal.{0}) ≤ #α ∧ #α < Cardinal.continuum.{0} ∧
    (∀ i, (D i).Countable ∧ Dense (D i)) ∧
    (∀ i j, i ≠ j → ∀ h : X ≃ₜ X, h '' D i ≠ D j) ∧
    ∀ E : Set X, E.Countable → Dense E → ∃ (i : α) (h : X ≃ₜ X), h '' D i = E

/-- Problem 17.2: does there exist an infinite compact Hausdorff uniquely homogeneous space?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 17.2,
p. 61; Type A (ZFC)]. -/
def ExistsInfiniteCompactUniquelyHomogeneousSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ CompactSpace X ∧ T2Space X ∧ IsUniquelyHomogeneous X

/-- Problem 17.12: does there exist an infinite Polish uniquely homogeneous space?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill), Problem 17.12,
p. 67; Type A (ZFC)]. -/
def ExistsInfinitePolishUniquelyHomogeneousSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ PolishSpace X ∧ IsUniquelyHomogeneous X

/-- Problem 17.13(a): do there exist Tychonoff uniquely homogeneous spaces of arbitrarily large
weight? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill),
Problem 17.13, p. 67; Type A (ZFC)]. -/
def UniquelyHomogeneousSpacesArbitrarilyLargeWeight : Prop :=
  ∀ κ : Cardinal.{0}, ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsUniquelyHomogeneous X ∧ κ ≤ topWeight X

/-- Problem 17.13(b): does every compact Hausdorff space embed into a Tychonoff uniquely
homogeneous space? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1 (Arhangel'skii–van Mill),
Problem 17.13, p. 67; Type A (ZFC)]. -/
def EveryCompactEmbedsInUniquelyHomogeneousSpace : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K →
    ∃ (X : Type) (_ : TopologicalSpace X) (e : K → X),
      T35Space X ∧ IsUniquelyHomogeneous X ∧ IsEmbedding e

/-- Problem 17.17(a): is every first-countable uniquely homogeneous compact Hausdorff space finite
(of cardinality at most 2)? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 17.17, p. 69; Type A (ZFC)]. -/
def FirstCountableUniquelyHomogeneousCompactFinite : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → FirstCountableTopology X → IsUniquelyHomogeneous X →
    #X ≤ (2 : Cardinal.{0})

/-- Problem 17.17(b): is every perfectly normal uniquely homogeneous compact Hausdorff space finite
(of cardinality at most 2)? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 17.17, p. 69; Type A (ZFC)]. -/
def PerfectlyNormalUniquelyHomogeneousCompactFinite : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → PerfectlyNormalSpace X → IsUniquelyHomogeneous X →
    #X ≤ (2 : Cardinal.{0})

/-- Problem 17.18: does there exist a Tychonoff uniquely homogeneous space not homeomorphic to any
semitopological group? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 1
(Arhangel'skii–van Mill), Problem 17.18, p. 69; Type A (ZFC)]. -/
def TychonoffUniquelyHomogeneousNotHomeoSemitopologicalGroup : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsUniquelyHomogeneous X ∧
    ¬ ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      IsSemitopologicalGroup G ∧ Nonempty (X ≃ₜ G)

/-! ## Section 2: Topology in Functional Analysis (Cascales & Orihuela, pp. 100–172) -/

/-- Question 2.16: if `K` is a compact Hausdorff space whose off-diagonal `(K × K) \ Δ` is
dominated by `ℕ^ℕ` (covered by an order-preserving family of compact subsets indexed by `ℕ^ℕ`),
must `K` be metrizable in ZFC? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 3
(Cascales–Orihuela), Question 2.16, pp. 111 & 114; Type A (ZFC)]. -/
def CompactOffDiagonalDominatedByIrrationalsMetrizable : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K →
    (∃ A : (ℕ → ℕ) → Set (K × K),
      (∀ α, IsCompact (A α) ∧ ∀ p ∈ A α, p.1 ≠ p.2) ∧
      (∀ α β : ℕ → ℕ, (∀ n, α n ≤ β n) → A α ⊆ A β) ∧
      ⋃ α, A α = {p : K × K | p.1 ≠ p.2}) →
    MetrizableSpace K

/-- Question 2.18 (Shakhmatov): is every perfectly normal compact convex subset of a Hausdorff
locally convex topological vector space metrizable?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 3 (Cascales–Orihuela), Question 2.18, p. 114;
Type A (ZFC)]. -/
def ConvexCompactPerfectlyNormalMetrizable : Prop :=
  ∀ (E : Type) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] (K : Set E),
    IsLocallyConvexTVS E → IsCompact K → IsConvexSet K → PerfectlyNormalSpace K →
    MetrizableSpace K

/-- Question 3.23: if a compact Hausdorff space `K` has the `T₀(*)` separation property, must the
weak* dual unit ball `B_{C(K)*}` also have `T₀(*)`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 3 (Cascales–Orihuela), Question 3.23, p. 133;
Type A (ZFC)]. -/
def CompactTZeroStarImpliesDualBallWeakStarTZeroStar : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K → HasTZeroStarSeparation K →
    let B := {μ : C(K, ℝ) →L[ℝ] ℝ // ∀ f : C(K, ℝ), (∀ x : K, |f x| ≤ 1) → |μ f| ≤ 1}
    letI : TopologicalSpace B := TopologicalSpace.induced Subtype.val (weakStarTop C(K, ℝ))
    HasTZeroStarSeparation B

/-- Conjecture before Question 3.23: if a real Banach space `E` has a weak* dual unit ball with
the `T₀(*)` separation property, does `E*` admit an equivalent dual strictly convex norm?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 3 (Cascales–Orihuela), p. 133; Type A (ZFC)]. -/
def BanachDualBallTZeroStarAdmitsDualStrictlyConvexNorm : Prop :=
  ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E], CompleteSpace E →
    (let B := {φ : E →L[ℝ] ℝ // ‖φ‖ ≤ 1}
     letI : TopologicalSpace B := TopologicalSpace.induced Subtype.val (weakStarTop E)
     HasTZeroStarSeparation B) →
    ∃ p : (E →L[ℝ] ℝ) → ℝ, IsDualStrictlyConvexNorm p

/-- Question 3.25: if `K` is a descriptive compact Hausdorff space (admits a `σ`-isolated network),
does `C(K)` admit an equivalent strictly convex norm?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 3 (Cascales–Orihuela), Question 3.25, p. 133;
Type A (ZFC)]. -/
def DescriptiveCompactAdmitsStrictlyConvexNormCK : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K → IsDescriptiveSpace K →
    ∃ p : C(K, ℝ) → ℝ, IsStrictlyConvexNormCK p

/-- Question 3.26: if `K` is a compact Hausdorff space such that `C(K)` admits an equivalent
Fréchet-differentiable norm, does `C(K)` admit an equivalent LUR norm?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 3 (Cascales–Orihuela), Question 3.26, p. 133;
Type A (ZFC)]. -/
def CompactCKFrechetDiffNormImpliesLurNorm : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K →
    (∃ p : C(K, ℝ) → ℝ, IsFrechetDiffNormCK p) →
    ∃ q : C(K, ℝ) → ℝ, IsLurNormCK q

/-- Section 5.1: for every pointwise compact space `K ⊆ ℝ^P` of Baire-1 functions on a Polish
space `P` each having at most countably many points of discontinuity, do the pointwise and
supremum-norm Borel `σ`-algebras coincide on `C(K)`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 3 (Cascales–Orihuela), Sec. 5.1, p. 155;
Type A (ZFC)]. -/
def RosenthalCountableDiscontinuitiesPointwiseNormBorelCoincideCK : Prop :=
  ∀ (P : Type) [TopologicalSpace P] (K : Set (P → ℝ)),
    PolishSpace P → IsCompact K →
    (∀ f ∈ K, IsBaireOneFun f ∧ {p : P | ¬ ContinuousAt f p}.Countable) →
    ∀ B : Set C(K, ℝ), IsBorelSet B ↔ @IsBorelSet C(K, ℝ) (pointwiseTopCK K) B

/-- Section 5.1 (slicely isolated network versus pointwise-Kadec norm conjecture): for a compact
Hausdorff space `K`, is the existence of a sequence `(A_n)` in `C(K)` whose traces on pointwise
open sets form a norm-topology network equivalent to admitting an equivalent norm on `C(K)` whose
unit sphere has coincident pointwise and norm topologies?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 3 (Cascales–Orihuela), Sec. 5.1, p. 155;
Type A (ZFC)]. -/
def CompactCKSlicelyIsolatedNetworkEquivalentPointwiseKadecNorm : Prop :=
  ∀ (K : Type) [TopologicalSpace K], CompactSpace K → T2Space K →
    ((∃ A : ℕ → Set C(K, ℝ),
        ∀ U : Set C(K, ℝ), IsOpen U → ∀ f ∈ U,
          ∃ (n : ℕ) (W : Set C(K, ℝ)), @IsOpen C(K, ℝ) (pointwiseTopCK K) W ∧
            f ∈ A n ∩ W ∧ A n ∩ W ⊆ U) ↔
      ∃ p : C(K, ℝ) → ℝ, IsEquivNormCK p ∧
        let S := {f : C(K, ℝ) // p f = 1}
        TopologicalSpace.induced (Subtype.val : S → C(K, ℝ)) ContinuousMap.compactOpen =
          TopologicalSpace.induced (Subtype.val : S → C(K, ℝ)) (pointwiseTopCK K))

/-- Section 5.7 (Keller's theorem for F-spaces): is every infinite-dimensional compact convex
subset of a complete metrizable real topological vector space (F-space) homeomorphic to the
Hilbert cube `[0, 1]^ℕ`? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 3
(Cascales–Orihuela), Sec. 5.7, p. 163; Type A (ZFC)]. -/
def InfiniteDimCompactConvexInFSpaceHomeoHilbertCube : Prop :=
  ∀ (E : Type) [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] (K : Set E),
    IsCompletelyMetrizableSpace E →
    Continuous (fun p : E × E => p.1 + p.2) →
    Continuous (fun p : ℝ × E => p.1 • p.2) →
    IsCompact K → IsConvexSet K →
    (∀ (n : ℕ) (f : (Fin n → ℝ) → E),
      (∀ a b, f (a + b) = f a + f b) → (∀ (r : ℝ) (a : Fin n → ℝ), f (r • a) = r • f a) →
      ¬ K ⊆ range f) →
    Nonempty (K ≃ₜ (ℕ → unitInterval))

/-! ## Section 3: Descriptive Aspects of Rosenthal Compacta (Debs, pp. 211–233) -/

/-- Problem 4.5: does `[0, ω₁]` embed topologically into the space `B₂(2^ℕ)` of Baire class 2
real-valued functions on the Cantor set (pointwise topology) in ZFC?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 5 (Debs), Problem 4.5, p. 216;
Type A (ZFC)]. -/
def OmegaOnePlusOneEmbedsInBaireClassTwo : Prop :=
  ∃ e : OnePoint TopologyByExample.OmegaOne → ((ℕ → Bool) → ℝ),
    IsEmbedding e ∧ ∀ x, IsBaireTwoFun (e x)

/-- Problem 5.2: is the set of all `G_δ`-points of every Rosenthal compactum `K` comeagre
(residual) in `K`? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 5 (Debs), Problem 5.2,
p. 219; Type A (ZFC)]. -/
def RosenthalCompactGDeltaPointsComeagre : Prop :=
  ∀ (K : Type) [TopologicalSpace K], IsRosenthalCompact K →
    IsMeagre {x : K | ¬ IsGδ ({x} : Set K)}

/-- Problem 7.3: for a separable Rosenthal compactum `K`, if the canonical coding `ρ_{f̄}` relative
to some dense sequence `f̄` is Borel in `ℕ^ℕ`, must `ρ_{ḡ}` be Borel for every dense sequence `ḡ`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 5 (Debs), Problem 7.3, p. 222;
Type A (ZFC)]. -/
def SeparableRosenthalCanonicalCodingBorelInvariant : Prop :=
  ∀ (K : Type) [TopologicalSpace K] (f g : ℕ → K),
    IsRosenthalCompact K → Dense (range f) → Dense (range g) →
    IsBorelSet {σ : ℕ → ℕ | StrictMono σ ∧ ∃ x : K, Tendsto (fun n => f (σ n)) atTop (𝓝 x)} →
    IsBorelSet {σ : ℕ → ℕ | StrictMono σ ∧ ∃ x : K, Tendsto (fun n => g (σ n)) atTop (𝓝 x)}

/-- Problem 7.5(a): does every analytic Rosenthal compactum `H` embed into a separable Rosenthal
compactum `H̃` such that `H̃ \ H` is a countable dense discrete subspace of `H̃`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 5 (Debs), Problem 7.5, p. 223;
Type A (ZFC)]. -/
def AnalyticRosenthalEmbedsWithCountableDiscreteDenseComplement : Prop :=
  ∀ (H : Type) [TopologicalSpace H], IsAnalyticRosenthalCompact H →
    ∃ (H' : Type) (_ : TopologicalSpace H') (e : H → H'),
      IsRosenthalCompact H' ∧ SeparableSpace H' ∧ IsEmbedding e ∧
      (range e)ᶜ.Countable ∧ Dense (range e)ᶜ ∧ IsDiscrete (range e)ᶜ

/-- Problem 7.5(b): if an analytic Rosenthal compactum `H` is a closed subspace of a separable
Rosenthal compactum `K`, does there exist a closed subspace `H̃ ⊆ K` containing `H` such that
`H̃ \ H` is a countable dense discrete subspace of `H̃`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 5 (Debs), Problem 7.5, p. 223;
Type A (ZFC)]. -/
def AnalyticRosenthalSubcompactHasCountableDiscreteDenseComplementInside : Prop :=
  ∀ (K : Type) [TopologicalSpace K] (H : Set K),
    IsRosenthalCompact K → SeparableSpace K → IsClosed H → IsAnalyticRosenthalCompact H →
    ∃ H' : Set K, IsClosed H' ∧ H ⊆ H' ∧
      let D : Set H' := {x : H' | x.val ∉ H}
      D.Countable ∧ Dense D ∧ IsDiscrete D

/-- Problem 11.2 (Marciszewski–Pol Conjecture): for every separable Rosenthal compactum `K` and
countable dense subset `D ⊆ K`, is `C_D(K)` Borel in `ℝ^D` if and only if `K` embeds into
`B₁(2^ℕ)`? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 5 (Debs), Problem 11.2, p. 228;
Type A (ZFC)]. -/
def MarciszewskiPolConjectureBorelRestrictionIffBaireOneCantor : Prop :=
  ∀ (K : Type) [TopologicalSpace K] (D : Set K),
    IsRosenthalCompact K → D.Countable → Dense D →
    (IsBorelSet {g : D → ℝ | ∃ f : C(K, ℝ), ∀ d : D, g d = f d.val} ↔
      ∃ e : K → ((ℕ → Bool) → ℝ), IsEmbedding e ∧ ∀ k : K, IsBaireOneFun (e k))

/-- Remark before Problem 11.2: does there exist a separable Rosenthal compactum `K`, a finite
level `n : ℕ`, and two countable dense subsets `D, D' ⊆ K` such that `C_D(K)` lies in the
multiplicative Borel class `Π⁰_{n+1}` while `C_{D'}(K)` does not?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 5 (Debs), p. 228; Type A (ZFC)]. -/
def SeparableRosenthalFiniteBorelClassDependsOnDenseSubset : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K) (D D' : Set K) (n : ℕ),
    IsRosenthalCompact K ∧ D.Countable ∧ Dense D ∧ D'.Countable ∧ Dense D' ∧
    IsMultiplicativeBorelLe n {g : D → ℝ | ∃ f : C(K, ℝ), ∀ d : D, g d = f d.val} ∧
    ¬ IsMultiplicativeBorelLe n {g : D' → ℝ | ∃ f : C(K, ℝ), ∀ d : D', g d = f d.val}

/-! ## Section 4: Minimality Conditions in Topological Groups (Dikranjan & Megrelishvili) -/

/-- Question 3.4: is every closed super-normal subgroup (`H · C_G(H) = G`) of a minimal topological
group minimal? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 3.4, p. 244; Type A (ZFC)]. -/
def ClosedSuperNormalSubgroupOfMinimalGroupIsMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsMinimalGroup G → IsClosed (H : Set G) → IsSuperNormalSubgroup H → IsMinimalGroup H

/-- Question 3.10(b) (solvable case): is every solvable totally minimal topological group
precompact? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 3.10(b), p. 246; Type A (ZFC)]. -/
def SolvableTotallyMinimalGroupIsPrecompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTotallyMinimalGroup G → IsSolvableGroup G → IsPrecompactGroup G

/-- Question 3.10(b) (metabelian case): is every metabelian totally minimal topological group
precompact? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 3.10(b), p. 246; Type A (ZFC)]. -/
def MetabelianTotallyMinimalGroupIsPrecompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTotallyMinimalGroup G → IsMetabelianGroup G → IsPrecompactGroup G

/-- Question 3.24 (Uspenskij): is every arbitrary Cartesian product of Raĭkov-complete minimal
topological groups minimal? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6
(Dikranjan–Megrelishvili), Question 3.24, p. 252; Type A (ZFC)]. -/
def ArbitraryProductOfRaikovCompleteMinimalGroupsIsMinimal : Prop :=
  ∀ (ι : Type) (G : ι → Type) [∀ i, Group (G i)] [∀ i, TopologicalSpace (G i)],
    (∀ i, IsRaikovCompleteGroup (G i) ∧ IsMinimalGroup (G i)) →
    IsMinimalGroup (∀ i, G i)

/-- Countable power specialization of Uspenskij's Question 3.24: is the countable power `G^ℕ` of
every Raĭkov-complete minimal topological group minimal?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 3.24,
p. 252; Type A (ZFC)]. -/
def CountablePowerOfRaikovCompleteMinimalGroupIsMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsRaikovCompleteGroup G → IsMinimalGroup G → IsMinimalGroup (ℕ → G)

/-- Question 4.28 (`n`-sphere, `n ≥ 2`): for every `n ≥ 2`, is the `n`-sphere `S^n` M-compact?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 4.28,
p. 263; Type A (ZFC)]. -/
def SphereHigherDimIsMCompact : Prop :=
  ∀ n : ℕ, 2 ≤ n → IsMCompact (OnePoint (Fin n → ℝ))

/-- Question 4.28 (2-sphere): is the 2-sphere `S²` M-compact?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 4.28,
p. 263; Type A (ZFC)]. -/
def TwoSphereIsMCompact : Prop :=
  IsMCompact (OnePoint (Fin 2 → ℝ))

/-- Question 4.28 (Möbius band): is the compact Möbius band M-compact?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 4.28,
p. 263; Type A (ZFC)]. -/
def MobiusBandIsMCompact : Prop :=
  ∀ (M : Type) [TopologicalSpace M] (q : unitInterval × unitInterval → M),
    Topology.IsQuotientMap q →
    (∀ p r : unitInterval × unitInterval, q p = q r ↔
      p = r ∨
      (p.1 = 0 ∧ r.1 = 1 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1) ∨
      (p.1 = 1 ∧ r.1 = 0 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1)) →
    IsMCompact M

/-- Question 4.28 (Klein bottle): is the compact Klein bottle M-compact?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 4.28,
p. 263; Type A (ZFC)]. -/
def KleinBottleIsMCompact : Prop :=
  ∀ (K : Type) [TopologicalSpace K] (q : unitInterval × unitInterval → K),
    Topology.IsQuotientMap q →
    (∀ p r : unitInterval × unitInterval, q p = q r ↔
      p = r ∨
      (p.1 = 0 ∧ r.1 = 1 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1) ∨
      (p.1 = 1 ∧ r.1 = 0 ∧ (p.2 : ℝ) + (r.2 : ℝ) = 1) ∨
      (p.1 = r.1 ∧ ((p.2 = 0 ∧ r.2 = 1) ∨ (p.2 = 1 ∧ r.2 = 0))) ∨
      ((p.1 = 0 ∨ p.1 = 1) ∧ (r.1 = 0 ∨ r.1 = 1) ∧
       (p.2 = 0 ∨ p.2 = 1) ∧ (r.2 = 0 ∨ r.2 = 1))) →
    IsMCompact K

/-- Question 4.30: is every homogeneous zero-dimensional non-metrizable compact Hausdorff space
M-compact? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 4.30, p. 263; Type A (ZFC)]. -/
def HomogeneousZeroDimNonMetrizableCompactIsMCompact : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → ZeroDimensionalSpace K → IsHomogeneousSpace K →
    ¬ MetrizableSpace K → IsMCompact K

/-- Question 4.32 (Uspenskij): is the Hilbert cube `[0, 1]^ℕ` M-compact?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 4.32,
p. 264; Type A (ZFC)]. -/
def HilbertCubeIsMCompact : Prop :=
  IsMCompact (ℕ → unitInterval)

/-- Question 4.36 (Uspenskij): is the isometry group `Iso(𝕌)` of the Urysohn universal separable
metric space `𝕌` (with the pointwise topology) minimal?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 4.36,
p. 265; Type A (ZFC)]. -/
def IsometryGroupUrysohnSpaceIsMinimal : Prop :=
  ∀ (U : Type) [MetricSpace U], IsUrysohnUniversalSpace U →
    ∀ (G : Type) [Group G] [TopologicalSpace G]
      (e : G ≃ₜ {φ : U → U // Bijective φ ∧ Isometry φ}),
      IsTopologicalGroup G →
      (∀ x : U, (e 1).val x = x) →
      (∀ a b : G, ∀ x : U, (e (a * b)).val x = (e a).val ((e b).val x)) →
      IsMinimalGroup G

/-- Question 4.38 (`K ⋊ K*` for strictly minimal topological fields): if `K` is a non-discrete
Hausdorff topological field that admits no strictly coarser Hausdorff `K`-vector-space topology on
itself, is the affine group `K ⋊ K*` minimal? [hart-van-mill-simon-2014-recent-progress-iii,
Ch. 6 (Dikranjan–Megrelishvili), Question 4.38, p. 266; Type A (ZFC)]. -/
def NonDiscreteMinimalFieldAffineGroupIsMinimal : Prop :=
  ∀ (K : Type) [Field K] [t : TopologicalSpace K],
    T2Space K → ¬ DiscreteTopology K →
    Continuous (fun p : K × K => p.1 + p.2) →
    Continuous (fun x : K => -x) →
    Continuous (fun p : K × K => p.1 * p.2) →
    ContinuousOn (fun x : K => x⁻¹) {x : K | x ≠ 0} →
    (∀ t' : TopologicalSpace K, t ≤ t' → @T2Space K t' →
      @Continuous (K × K) K (@instTopologicalSpaceProd K K t' t') t' (fun p => p.1 + p.2) →
      @Continuous K K t' t' (fun x => -x) →
      @Continuous (K × K) K (@instTopologicalSpaceProd K K t t') t' (fun p => p.1 * p.2) →
      t' = t) →
    ∀ (G : Type) [Group G] [TopologicalSpace G] (e : G ≃ₜ K × {x : K // x ≠ 0}),
      IsTopologicalGroup G →
      (∀ a b : G,
        (e (a * b)).1 = (e a).1 + (e a).2.val * (e b).1 ∧
        (e (a * b)).2.val = (e a).2.val * (e b).2.val) →
      IsMinimalGroup G

/-- Question 5.26(a): is every locally compact Hausdorff topological group a topological group
retract of a minimal locally compact Hausdorff topological group?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 5.26(a),
p. 282; Type A (ZFC)]. -/
def LocallyCompactGroupRetractOfMinimalLocallyCompactGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LocallyCompactSpace G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M),
      IsMinimalGroup M ∧ LocallyCompactSpace M ∧ IsGroupRetractOf G M

/-- Question 5.26(b) (Lie retract of minimal Lie): is every Lie group (locally compact NSS
Hausdorff group) a topological group retract of a minimal Lie group?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 5.26(b),
p. 282; Type A (ZFC)]. -/
def LieGroupRetractOfMinimalLieGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LocallyCompactSpace G → IsNssGroup G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M),
      IsMinimalGroup M ∧ LocallyCompactSpace M ∧ IsNssGroup M ∧ IsGroupRetractOf G M

/-- Question 5.26(b) (Lie retract of minimal locally compact): is every Lie group (locally compact
NSS Hausdorff group) a topological group retract of a minimal locally compact Hausdorff group?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 5.26(b),
p. 282; Type A (ZFC)]. -/
def LieGroupRetractOfMinimalLocallyCompactGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LocallyCompactSpace G → IsNssGroup G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M),
      IsMinimalGroup M ∧ LocallyCompactSpace M ∧ IsGroupRetractOf G M

/-- Problem 5.29 (countable minimal `Aut(G)`): does there exist a compact Hausdorff topological
group `G` whose topological automorphism group `Aut(G)` (compact-open topology) is countably
infinite and minimal? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6
(Dikranjan–Megrelishvili), Problem 5.29, p. 283; Type A (ZFC)]. -/
def ExistsCompactGroupWithCountableInfiniteMinimalAutGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G)
    (A : Type) (_ : Group A) (_ : TopologicalSpace A)
    (e : A ≃ₜ {φ : C(G, G) // Bijective φ ∧ ∀ x y : G, φ (x * y) = φ x * φ y}),
    IsTopologicalGroup G ∧ CompactSpace G ∧ T2Space G ∧
    IsMinimalGroup A ∧ Countable A ∧ Infinite A ∧
    (∀ x : G, (e 1).val x = x) ∧
    ∀ a b : A, ∀ x : G, (e (a * b)).val x = (e a).val ((e b).val x)

/-- Question 6.6 (separable Hilbert space `ℓ₂`): is the affine group `ℓ₂ ⋊ GL(ℓ₂)` minimal?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 6.6,
p. 290; Type A (ZFC)]. -/
def AffineGroupSeparableHilbertSpaceIsMinimal : Prop :=
  ∀ (V : Type) [NormedAddCommGroup V] [InnerProductSpace ℝ V],
    CompleteSpace V → SeparableSpace V → ¬ LocallyCompactSpace V →
    ∀ (G : Type) [Group G] [TopologicalSpace G]
      (e : G ≃ₜ V × {T : V →L[ℝ] V // Bijective T}),
      IsTopologicalGroup G →
      (∀ a b : G,
        (e (a * b)).1 = (e a).1 + (e a).2.val (e b).1 ∧
        ∀ v : V, (e (a * b)).2.val v = (e a).2.val ((e b).2.val v)) →
      IsMinimalGroup G

/-- Question 6.6 (general Banach space): is the affine group `V ⋊ GL(V)` minimal for every real
Banach space `V`? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 6.6, p. 290; Type A (ZFC)]. -/
def AffineGroupBanachSpaceIsMinimal : Prop :=
  ∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V], CompleteSpace V →
    ∀ (G : Type) [Group G] [TopologicalSpace G]
      (e : G ≃ₜ V × {T : V →L[ℝ] V // Bijective T}),
      IsTopologicalGroup G →
      (∀ a b : G,
        (e (a * b)).1 = (e a).1 + (e a).2.val (e b).1 ∧
        ∀ v : V, (e (a * b)).2.val v = (e a).2.val ((e b).2.val v)) →
      IsMinimalGroup G

/-- Question 6.10 (Ferri–Galindo): does every Hausdorff abelian topological group admit a
continuous injective representation by linear isometries on a reflexive real Banach space?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 6.10,
p. 292; Type A (ZFC)]. -/
def EveryAbelianGroupHasInjectiveReflexiveRepresentation : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G], IsTopologicalGroup G → T2Space G →
    ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V)
      (h : G → {T : V →L[ℝ] V // Bijective T ∧ ∀ v : V, ‖T v‖ = ‖v‖}),
      CompleteSpace V ∧
      (∀ Φ : (V →L[ℝ] ℝ) →L[ℝ] ℝ, ∃ v : V, ∀ φ : V →L[ℝ] ℝ, Φ φ = φ v) ∧
      Injective h ∧
      (∀ v : V, Continuous (fun g : G => (h g).val v)) ∧
      (∀ v : V, (h 1).val v = v) ∧
      ∀ a b : G, ∀ v : V, (h (a * b)).val v = (h a).val ((h b).val v)

/-- Question 7.34(a): is every locally minimal abelian topological group locally GTG?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 7.34(a),
p. 301; Type A (ZFC)]. -/
def LocallyMinimalAbelianGroupIsLocallyGtg : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsLocallyMinimalGroup G → IsLocallyGtgGroup G

/-- Question 7.34(b): is every locally minimal NSS abelian topological group locally GTG?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 7.34(b),
p. 301; Type A (ZFC)]. -/
def LocallyMinimalNssAbelianGroupIsLocallyGtg : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsLocallyMinimalGroup G → IsNssGroup G → IsLocallyGtgGroup G

/-- Question 7.35(a): does the countable infinite Boolean group `⨁_{n : ℕ} ℤ/2ℤ` admit a
non-discrete Hausdorff locally minimal group topology?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 7.35(a),
p. 301; Type A (ZFC)]. -/
def CountableBooleanGroupAdmitsNondiscreteLocallyMinimalTopology : Prop :=
  ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
    IsCountableCyclicDirectSum 2 G ∧ IsLocallyMinimalGroup G ∧ ¬ DiscreteTopology G

/-- Question 7.35(b): for every prime `p`, does the countable direct sum `⨁_{n : ℕ} ℤ/pℤ` admit
a non-discrete Hausdorff locally minimal group topology?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 7.35(b),
p. 301; Type A (ZFC)]. -/
def CountablePrimeExponentGroupAdmitsNondiscreteLocallyMinimalTopology : Prop :=
  ∀ p : ℕ, 2 ≤ p → (∀ d : ℕ, d ∣ p → d = 1 ∨ d = p) →
    ∃ (G : Type) (_ : CommGroup G) (_ : TopologicalSpace G),
      IsCountableCyclicDirectSum p G ∧ IsLocallyMinimalGroup G ∧ ¬ DiscreteTopology G

/-- Problem 7.49: if every subgroup of a locally compact connected Hausdorff topological group `G`
is locally minimal, must `G` be a Lie group (equivalently, NSS)?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Problem 7.49,
p. 304; Type A (ZFC)]. -/
def LocallyCompactConnectedAllSubgroupsLocallyMinimalIsLie : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → LocallyCompactSpace G → ConnectedSpace G →
    (∀ H : Subgroup G, IsLocallyMinimalGroup H) → IsNssGroup G

/-- Problem 7.51 (Hilbert cube): is `Homeo([0, 1]^ℕ)` locally minimal?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Problem 7.51,
p. 305; Type A (ZFC)]. -/
def HilbertCubeHomeoGroupLocallyMinimal : Prop :=
  IsHomeoGroupLocallyMinimal (ℕ → unitInterval)

/-- Problem 7.51 (unit square): is `Homeo([0, 1]²)` locally minimal?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Problem 7.51,
p. 305; Type A (ZFC)]. -/
def UnitSquareHomeoGroupLocallyMinimal : Prop :=
  IsHomeoGroupLocallyMinimal (unitInterval × unitInterval)

/-- Question 8.16: is every sequentially complete totally minimal nilpotent topological group
compact? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 8.16, p. 309; Type A (ZFC)]. -/
def SequentiallyCompleteTotallyMinimalNilpotentIsCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSequentiallyCompleteGroup G → IsTotallyMinimalGroup G → IsNilpotentGroup G →
    CompactSpace G

/-- Question 8.17(i) (commutator subgroup): for every countably compact totally minimal
topological group `G`, is its derived subgroup `G'` totally minimal?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.17(i),
p. 309; Type A (ZFC)]. -/
def CountablyCompactTotallyMinimalDerivedSubgroupTotallyMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    CountablyCompactSpace G → IsTotallyMinimalGroup G →
    IsTotallyMinimalGroup
      (Subgroup.closure {g : G | ∃ a b : G, g = a * b * a⁻¹ * b⁻¹})

/-- Question 8.17(i) (connected component): for every countably compact totally minimal topological
group `G`, is its identity connected component `c(G)` totally minimal?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.17(i),
p. 309; Type A (ZFC)]. -/
def CountablyCompactTotallyMinimalComponentTotallyMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (C : Subgroup G),
    CountablyCompactSpace G → IsTotallyMinimalGroup G →
    (C : Set G) = connectedComponent (1 : G) →
    IsTotallyMinimalGroup C

/-- Question 8.17(ii) (solvable): is every solvable countably compact totally minimal topological
group compact? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 8.17(ii), p. 309; Type A (ZFC)]. -/
def SolvableCountablyCompactTotallyMinimalIsCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    CountablyCompactSpace G → IsTotallyMinimalGroup G → IsSolvableGroup G → CompactSpace G

/-- Question 8.17(ii) (metabelian): is every metabelian countably compact totally minimal
topological group compact? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6
(Dikranjan–Megrelishvili), Question 8.17(ii), p. 309; Type A (ZFC)]. -/
def MetabelianCountablyCompactTotallyMinimalIsCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    CountablyCompactSpace G → IsTotallyMinimalGroup G → IsMetabelianGroup G → CompactSpace G

/-- Question 8.17(iii) (solvable sequentially complete): is every solvable sequentially complete
totally minimal topological group compact? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6
(Dikranjan–Megrelishvili), Question 8.17(iii), p. 309; Type A (ZFC)]. -/
def SolvableSequentiallyCompleteTotallyMinimalIsCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSequentiallyCompleteGroup G → IsTotallyMinimalGroup G → IsSolvableGroup G → CompactSpace G

/-- Question 8.17(iii) (metabelian sequentially complete): is every metabelian sequentially
complete totally minimal topological group compact?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.17(iii),
p. 309; Type A (ZFC)]. -/
def MetabelianSequentiallyCompleteTotallyMinimalIsCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSequentiallyCompleteGroup G → IsTotallyMinimalGroup G → IsMetabelianGroup G → CompactSpace G

/-- Question 8.22(1): is every countably compact minimal topological group covered by its compact
subgroups? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 8.22(1), p. 310; Type A (ZFC)]. -/
def CountablyCompactMinimalGroupCoveredByCompactSubgroups : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    CountablyCompactSpace G → IsMinimalGroup G →
    ∀ g : G, ∃ K : Subgroup G, g ∈ K ∧ IsCompact (K : Set G)

/-- Question 8.22(2): for every sequentially complete minimal topological group `G`, is the center
of its identity connected component `c(G)` covered by compact subgroups?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.22(2),
p. 311; Type A (ZFC)]. -/
def SequentiallyCompleteMinimalComponentCenterCoveredByCompactSubgroups : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSequentiallyCompleteGroup G → IsMinimalGroup G →
    ∀ g ∈ connectedComponent (1 : G),
      (∀ x ∈ connectedComponent (1 : G), g * x = x * g) →
      ∃ K : Subgroup G, g ∈ K ∧ IsCompact (K : Set G)

/-- Question 8.22(3)a: is every countably compact Hausdorff topological group a closed subgroup of
a countably compact minimal topological group? [hart-van-mill-simon-2014-recent-progress-iii,
Ch. 6 (Dikranjan–Megrelishvili), Question 8.22(3), p. 311; Type A (ZFC)]. -/
def CountablyCompactGroupClosedSubgroupOfCountablyCompactMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M) (φ : G →* M),
      CountablyCompactSpace M ∧ IsMinimalGroup M ∧ IsClosedEmbedding φ

/-- Question 8.22(3)b: is every countably compact Hausdorff topological group a topological group
retract of a countably compact minimal topological group?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.22(3),
p. 311; Type A (ZFC)]. -/
def CountablyCompactGroupRetractOfCountablyCompactMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M),
      CountablyCompactSpace M ∧ IsMinimalGroup M ∧ IsGroupRetractOf G M

/-- Question 8.22(3)c: is every countably compact Hausdorff topological group a closed subgroup of
a countably compact totally minimal topological group?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.22(3),
p. 311; Type A (ZFC)]. -/
def CountablyCompactGroupClosedSubgroupOfCountablyCompactTotallyMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M) (φ : G →* M),
      CountablyCompactSpace M ∧ IsTotallyMinimalGroup M ∧ IsClosedEmbedding φ

/-- Question 8.22(3)d: is every countably compact Hausdorff topological group a topological group
retract of a countably compact totally minimal topological group?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.22(3),
p. 311; Type A (ZFC)]. -/
def CountablyCompactGroupRetractOfCountablyCompactTotallyMinimal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    ∃ (M : Type) (_ : Group M) (_ : TopologicalSpace M),
      CountablyCompactSpace M ∧ IsTotallyMinimalGroup M ∧ IsGroupRetractOf G M

/-- Question 8.23: if `G` is a countably compact minimal nilpotent topological group whose identity
connected component `c(G)` has non-measurable cardinality, must `c(G)` be compact?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.23,
p. 311; Type A (ZFC)]. -/
def CountablyCompactMinimalNilpotentNonMeasurableComponentCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    CountablyCompactSpace G → IsMinimalGroup G → IsNilpotentGroup G →
    IsNonMeasurableType (connectedComponent (1 : G)) →
    IsCompact (connectedComponent (1 : G))

/-- After Corollary 8.26: is every hereditarily disconnected sequentially complete minimal
nilpotent topological group zero-dimensional (`dim G = 0`)?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), p. 312;
Type A (ZFC)]. -/
def SequentiallyCompleteMinimalHereditarilyDisconnectedNilpotentZeroDim : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSequentiallyCompleteGroup G → IsMinimalGroup G → IsNilpotentGroup G →
    TotallyDisconnectedSpace G → CozeroCoveringDimLe 0 G

/-- Question 8.27: if `G` is a sequentially complete minimal abelian topological group, must the
quotient group `G / c(G)` be sequentially complete?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.27,
p. 312; Type A (ZFC)]. -/
def SequentiallyCompleteMinimalAbelianQuotientByComponentSeqComplete : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G]
    (Q : Type) [CommGroup Q] [TopologicalSpace Q] (q : G →* Q),
    IsSequentiallyCompleteGroup G → IsMinimalGroup G →
    IsTopologicalGroup Q → T2Space Q →
    Topology.IsQuotientMap q →
    (∀ g : G, q g = 1 ↔ g ∈ connectedComponent (1 : G)) →
    IsSequentiallyCompleteGroup Q

/-- Question 8.28(a): does every totally disconnected sequentially complete Hausdorff topological
group admit a coarser Hausdorff zero-dimensional group topology?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.28(a),
p. 312; Type A (ZFC)]. -/
def TotallyDisconnectedSeqCompleteGroupHasCoarserZeroDimTopology : Prop :=
  ∀ (G : Type) [Group G] [t : TopologicalSpace G],
    IsSequentiallyCompleteGroup G → HasTrivialQuasiComponent G →
    ∃ t' : TopologicalSpace G, t ≤ t' ∧ @IsTopologicalGroup G t' _ ∧
      @T2Space G t' ∧ @ZeroDimensionalSpace G t'

/-- Question 8.28(b) (totally disconnected): is every minimal totally disconnected sequentially
complete topological group zero-dimensional? [hart-van-mill-simon-2014-recent-progress-iii,
Ch. 6 (Dikranjan–Megrelishvili), Question 8.28(b), p. 312; Type A (ZFC)]. -/
def MinimalTotallyDisconnectedSeqCompleteGroupZeroDim : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsMinimalGroup G → IsSequentiallyCompleteGroup G → HasTrivialQuasiComponent G →
    ZeroDimensionalSpace G

/-- Question 8.28(b) (hereditarily disconnected): is every minimal hereditarily disconnected
sequentially complete topological group zero-dimensional?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 8.28(b),
p. 312; Type A (ZFC)]. -/
def MinimalHereditarilyDisconnectedSeqCompleteGroupZeroDim : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsMinimalGroup G → IsSequentiallyCompleteGroup G → TotallyDisconnectedSpace G →
    ZeroDimensionalSpace G

/-- Question 9.1(ii): does every infinite countably compact totally minimal topological group
contain a nontrivial convergent sequence? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6
(Dikranjan–Megrelishvili), Question 9.1(ii), p. 314; Type A (ZFC)]. -/
def CountablyCompactTotallyMinimalGroupHasConvSeq : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    Infinite G → CountablyCompactSpace G → IsTotallyMinimalGroup G →
    HasNontrivialConvergentSequence G

/-- Question 9.1(iii): does every infinite totally minimal topological group contain a nontrivial
convergent sequence? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6
(Dikranjan–Megrelishvili), Question 9.1(iii), p. 314; Type A (ZFC)]. -/
def InfiniteTotallyMinimalGroupHasConvSeq : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    Infinite G → IsTotallyMinimalGroup G → HasNontrivialConvergentSequence G

/-- Question 9.4 (precompact): if `G` is a precompact Hausdorff abelian topological group with no
nontrivial quasi-convex null sequence, must either `G[2]` or `G[3]` be sequentially open in `G`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 9.4,
p. 315; Type A (ZFC)]. -/
def PrecompactAbelianNoQuasiConvexNullSeqTwoOrThreeTorsionSeqOpen : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsPrecompactGroup G → T2Space G →
    (∀ s : ℕ → G, Tendsto s atTop (𝓝 (1 : G)) → (∀ n, s n ≠ 1) →
      ¬ IsQuasiConvexSet (insert (1 : G) (range s))) →
    IsSequentiallyOpen {x : G | x ^ 2 = 1} ∨ IsSequentiallyOpen {x : G | x ^ 3 = 1}

/-- Question 9.4 (locally precompact): if `G` is a locally precompact Hausdorff abelian topological
group with no nontrivial quasi-convex null sequence, must either `G[2]` or `G[3]` be sequentially
open in `G`? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 9.4, p. 315; Type A (ZFC)]. -/
def LocallyPrecompactAbelianNoQuasiConvexNullSeqTwoOrThreeTorsionSeqOpen : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsLocallyPrecompactGroup G → T2Space G →
    (∀ s : ℕ → G, Tendsto s atTop (𝓝 (1 : G)) → (∀ n, s n ≠ 1) →
      ¬ IsQuasiConvexSet (insert (1 : G) (range s))) →
    IsSequentiallyOpen {x : G | x ^ 2 = 1} ∨ IsSequentiallyOpen {x : G | x ^ 3 = 1}

/-- Remark 9.18: does every countably compact nilpotent Hausdorff topological group contain no
proper totally dense countably compact subgroup? [hart-van-mill-simon-2014-recent-progress-iii,
Ch. 6 (Dikranjan–Megrelishvili), Remark 9.18, p. 319; Type A (ZFC)]. -/
def CountablyCompactNilpotentGroupNoProperTotallyDenseCCSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G),
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → IsNilpotentGroup G →
    IsTotallyDenseSubgroup H → CountablyCompactSpace H → (H : Set G) = univ

/-- Remark 9.24(a): does every minimal countably compact connected topological group admit a
suitable set? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Remark 9.24(a), p. 320; Type A (ZFC)]. -/
def MinimalCountablyCompactConnectedGroupHasSuitableSet : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsMinimalGroup G → CountablyCompactSpace G → ConnectedSpace G →
    ∃ S : Set G, IsSuitableSet S

/-- Question 9.25 (general): does every totally minimal topological group admit a suitable set?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 9.25,
p. 320; Type A (ZFC)]. -/
def TotallyMinimalGroupHasSuitableSet : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTotallyMinimalGroup G → ∃ S : Set G, IsSuitableSet S

/-- Question 9.25 (precompact): does every precompact totally minimal topological group admit a
suitable set? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 9.25, p. 320; Type A (ZFC)]. -/
def PrecompactTotallyMinimalGroupHasSuitableSet : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsPrecompactGroup G → IsTotallyMinimalGroup G → ∃ S : Set G, IsSuitableSet S

/-- Question 9.26(1): if `G` is a countably compact Hausdorff topological group with a compact
normal subgroup `N` such that `G / N` has a suitable set, must `G` admit a suitable set?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 9.26(1),
p. 320; Type A (ZFC)]. -/
def CountablyCompactQuotientByCompactNormalSuitableSetLifts : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G]
    (Q : Type) [Group Q] [TopologicalSpace Q] (q : G →* Q),
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    IsTopologicalGroup Q → T2Space Q → Topology.IsQuotientMap q →
    IsCompact {g : G | q g = 1} →
    (∃ S : Set Q, IsSuitableSet S) →
    ∃ S : Set G, IsSuitableSet S

/-- Question 9.26(2): if `G` is a countably compact totally minimal topological group whose
quotient `G / Z(G)` has a suitable set, must `G` admit a suitable set?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 9.26(2),
p. 321; Type A (ZFC)]. -/
def CountablyCompactTotallyMinimalQuotientByCenterSuitableSetLifts : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G]
    (Q : Type) [Group Q] [TopologicalSpace Q] (q : G →* Q),
    CountablyCompactSpace G → IsTotallyMinimalGroup G →
    IsTopologicalGroup Q → T2Space Q → Topology.IsQuotientMap q →
    (∀ g : G, q g = 1 ↔ ∀ x : G, g * x = x * g) →
    (∃ S : Set Q, IsSuitableSet S) →
    ∃ S : Set G, IsSuitableSet S

/-- Question 9.26(3): does every countably compact totally minimal topological group admit a
suitable set? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili),
Question 9.26(3), p. 321; Type A (ZFC)]. -/
def CountablyCompactTotallyMinimalGroupHasSuitableSet : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    CountablyCompactSpace G → IsTotallyMinimalGroup G → ∃ S : Set G, IsSuitableSet S

/-- Question 9.27: does every connected minimal abelian topological group admit a suitable set?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 6 (Dikranjan–Megrelishvili), Question 9.27,
p. 321; Type A (ZFC)]. -/
def ConnectedMinimalAbelianGroupHasSuitableSet : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    ConnectedSpace G → IsMinimalGroup G → ∃ S : Set G, IsSuitableSet S

/-- Question 9.30: is every pseudocompact Hausdorff abelian topological group admitting a totally
suitable set metrizable? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6
(Dikranjan–Megrelishvili), Question 9.30, p. 322; Type A (ZFC)]. -/
def PseudocompactAbelianWithTotallySuitableSetIsMetrizable : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → PseudocompactSpace G →
    (∃ S : Set G, IsTotallySuitableSet S) → MetrizableSpace G

/-- Question 9.36(a) (Guran): does there exist a minimal Hausdorff paratopological group that is
not a topological group? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 6
(Dikranjan–Megrelishvili), Question 9.36(a), p. 324; Type A (ZFC)]. -/
def ExistsMinimalHausdorffParatopologicalGroupNotTopologicalGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (t : TopologicalSpace G),
    @IsParatopologicalGroup G _ t ∧ @T2Space G t ∧ ¬ @IsTopologicalGroup G t _ ∧
    ∀ t' : TopologicalSpace G, t ≤ t' → @IsParatopologicalGroup G _ t' → @T2Space G t' → t' = t

/-! ## Section 5: Set-Theoretic Update on Topology (Dow, pp. 333–362) -/

/-- Section 5 (sequential order in ZFC): does there exist in ZFC a compact Hausdorff sequential
space of infinite sequential order? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 7 (Dow),
Sec. 5, p. 348; Type A (ZFC)]. -/
def ZfcCompactSequentialInfiniteSequentialOrder : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ∀ n : ℕ, ¬ HasFiniteSequentialOrderLe X n

/-- Section 5 (sequential order `> 4` in ZFC): does there exist in ZFC a compact Hausdorff
sequential space of sequential order strictly greater than 4?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 7 (Dow), Sec. 5, p. 348; Type A (ZFC)]. -/
def ZfcCompactSequentialOrderGtFour : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ HasFiniteSequentialOrderLe X 4

/-- Section 5 (sequential order `> 4` under `𝔟 = 𝔠`): assuming `𝔟 = 𝔠`, does there exist a
compact Hausdorff sequential space of sequential order strictly greater than 4?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 7 (Dow), Sec. 5, p. 348;
Type B (Conditional)]. -/
def BeqCCompactSequentialOrderGtFour : Prop :=
  TopologyByExample.OpenProblems.boundingNumber = Cardinal.continuum.{0} →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ HasFiniteSequentialOrderLe X 4

/-- Section 6 (consistent productivity of `M`-separability): is every product of two countable
regular `M`-separable (selectively separable) spaces `M`-separable? (Refuted by CH and
`MA(countable)`; consistency with ZFC is open.) [hart-van-mill-simon-2014-recent-progress-iii,
Ch. 7 (Dow), Sec. 6, p. 352; Type C (Consistency)]. -/
def CountableRegularMSeparableProductive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    Countable X → RegularSpace X → T1Space X → IsSelectivelySeparable X →
    Countable Y → RegularSpace Y → T1Space Y → IsSelectivelySeparable Y →
    IsSelectivelySeparable (X × Y)

/-! ## Section 6: Topics in Dimension Theory (Dydak & Koyama, pp. 363–400) -/

/-- Problem 3.25: do there exist two 3-dimensional compact metrizable ANRs `M` and `N` whose
product has covering dimension 5? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 8
(Dydak–Koyama), Problem 3.25, p. 372; Type A (ZFC)]. -/
def ThreeDimCompactAnrProductDimFive : Prop :=
  ∃ (M N : Type) (_ : TopologicalSpace M) (_ : TopologicalSpace N),
    IsCompactAnr M ∧ IsCompactAnr N ∧
    CoveringDimLe 3 M ∧ ¬ CoveringDimLe 2 M ∧
    CoveringDimLe 3 N ∧ ¬ CoveringDimLe 2 N ∧
    CoveringDimLe 5 (M × N) ∧ ¬ CoveringDimLe 4 (M × N)

/-- Problem 3.27: is every cell-like continuous Hausdorff image of a 3-dimensional compact
metrizable ANR at most 3-dimensional? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 8
(Dydak–Koyama), Problem 3.27, p. 372; Type A (ZFC)]. -/
def CellLikeImageOfThreeDimCompactAnrDimLeThree : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsCompactAnr X → CoveringDimLe 3 X → CompactSpace Y → MetrizableSpace Y →
    IsCellLikeMap f → CoveringDimLe 3 Y

/-- Section 4 (Pasynkov–Toruńczyk Theorem without dimension restriction on `Y`, version 1): for
every continuous map `f : X → Y` between compact metrizable spaces whose fibers all have covering
dimension `≤ k`, is `{g ∈ C(X, [0, 1]^k) | f Δ g has 0-dimensional fibers}` a dense `G_δ` subset
of `C(X, [0, 1]^k)`? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 4,
p. 373; Type A (ZFC)]. -/
def PasynkovTorunczykDenseGDeltaZeroDimFibersGeneralCompactum : Prop :=
  ∀ (k : ℕ) (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    Continuous f → (∀ y : Y, CoveringDimLe k (f ⁻¹' {y} : Set X)) →
    let G : Set C(X, Fin k → unitInterval) :=
      {g | ∀ p : Y × (Fin k → unitInterval),
        CoveringDimLe 0 ({x : X | f x = p.1 ∧ g x = p.2} : Set X)}
    Dense G ∧ IsGδ G

/-- Section 4 (Pasynkov–Toruńczyk Theorem without dimension restriction on `Y`, version 2): for
every `k ≥ 1` and every continuous map `f : X → Y` between compact metrizable spaces whose fibers
all have covering dimension `≤ k`, does there exist a `σ`-compact subset `A ⊆ X` with
`dim A ≤ k - 1` such that `f|_{X \ A}` has 0-dimensional fibers?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 4, p. 373;
Type A (ZFC)]. -/
def PasynkovTorunczykSigmaCompactRemovalGeneralCompactum : Prop :=
  ∀ (k : ℕ) (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    1 ≤ k → CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    Continuous f → (∀ y : Y, CoveringDimLe k (f ⁻¹' {y} : Set X)) →
    ∃ A : Set X, IsFSigma A ∧ CoveringDimLe (k - 1) A ∧
      ∀ y : Y, CoveringDimLe 0 ({x : X | x ∉ A ∧ f x = y} : Set X)

/-- Section 5.3: for every `n ≥ 3`, is the group `H_∂([0, 1]^n)` of self-homeomorphisms of the
`n`-cube fixing the boundary pointwise (with the compact-open topology) an absolute retract?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 5.3, p. 377;
Type A (ZFC)]. -/
def HomeoCubeFixingBoundaryIsAr : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    IsMetrizableAr
      {h : C(Fin n → unitInterval, Fin n → unitInterval) //
        Bijective h ∧ ∀ x : Fin n → unitInterval, (∃ i : Fin n, x i = 0 ∨ x i = 1) → h x = x}

/-- Section 5.3: for every `n ≥ 3`, is `H_∂([0, 1]^n)` homeomorphic to `ℝ^ℕ` (equivalently `ℓ₂`)?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 5.3, p. 377;
Type A (ZFC)]. -/
def HomeoCubeFixingBoundaryHomeoRealCountablePower : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    Nonempty
      ({h : C(Fin n → unitInterval, Fin n → unitInterval) //
        Bijective h ∧ ∀ x : Fin n → unitInterval, (∃ i : Fin n, x i = 0 ∨ x i = 1) → h x = x}
        ≃ₜ (ℕ → ℝ))

/-- Section 6.1 (Repovš–Semenov conjecture): if `X` is a paracompact Hausdorff space such that
every lower semicontinuous set-valued map from `X` into a `G_δ` subset `Y` of a real Banach space
with nonempty closed convex values admits a continuous selection, must `X` be a `C`-space?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 6.1, pp. 379–380;
Type A (ZFC)]. -/
def RepovsSemenovGDeltaSelectionImpliesCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], ParacompactSpace X → T2Space X →
    (∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] (Y : Set E) (F : X → Set Y),
      CompleteSpace E → IsGδ Y →
      (∀ x : X, (F x).Nonempty ∧ IsClosed (F x) ∧ IsConvexSet ((Subtype.val : Y → E) '' F x)) →
      (∀ U : Set Y, IsOpen U → IsOpen {x : X | (F x ∩ U).Nonempty}) →
      ∃ s : X → Y, Continuous s ∧ ∀ x : X, s x ∈ F x) →
    IsCSpace X

/-- Section 6.1: is every weakly infinite-dimensional compact metrizable space a `C`-space?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 6.1, p. 380;
Type A (ZFC)]. -/
def WeaklyInfiniteDimCompactMetricIsCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsWeaklyInfiniteDimensional X → IsCSpace X

/-- Section 6.1: is every weakly infinite-dimensional metrizable space a `C`-space?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 6.1, p. 380;
Type A (ZFC)]. -/
def WeaklyInfiniteDimMetrizableIsCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    MetrizableSpace X → IsWeaklyInfiniteDimensional X → IsCSpace X

/-- Section 6.2 (Borst's problem): for every separable metrizable space `X` and ordinal `α`, does
transfinite large inductive dimension `Ind(X) ≤ α` imply Borst's transfinite covering dimension
`dim_C(X) ≤ α`? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 6.2,
p. 381; Type A (ZFC)]. -/
def BorstTransfiniteDimCLeTransfiniteLargeInd : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    SeparableSpace X → MetrizableSpace X →
    SubspaceTransfiniteLargeIndLe α (univ : Set X) →
    BorstTransfiniteDimCLe α X

/-- Problem 7.4: for `n ≥ 4`, can the `n`-sphere `S^n` be embedded into the `n`-th symmetric
product `F_n(K)` of some finite topological graph `K`?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Problem 7.4, p. 384;
Type A (ZFC)]. -/
def SphereNEmbedsInNthSymmetricProductOfGraph : Prop :=
  ∃ (n : ℕ) (K : Type) (_ : TopologicalSpace K)
    (e : OnePoint (Fin n → ℝ) → SymmetricProductSpace K n),
    4 ≤ n ∧ IsFiniteTopologicalGraph K ∧ IsEmbedding e

/-- Section 7.4 (de Groot's conjecture for `n = 3`): for
`Z₃ = ([0, 1]³ × (0, 1]) ∪ (∂([0, 1]³) × {0})`, does the small inductive compactness degree equal
`def(Z₃) = 3` (equivalently, `¬ cmp(Z₃) ≤ 2`)?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 7.4, p. 386;
Type A (ZFC)]. -/
def DeGrootConjectureCompactnessDegreeZThree : Prop :=
  ¬ SmallInductiveCompactnessDegreeLe 2
    ({p : (Fin 3 → unitInterval) × unitInterval |
      (0 : ℝ) < (p.2 : ℝ) ∨ ∃ i : Fin 3, p.1 i = 0 ∨ p.1 i = 1} :
      Set ((Fin 3 → unitInterval) × unitInterval))

/-- Section 7.6 (Mazurkiewicz's Borel 2-point set problem): does there exist a Borel subset of the
Euclidean plane `ℝ × ℝ` intersecting every straight line in exactly 2 points?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 7.6, p. 387;
Type A (ZFC)]. -/
def ExistsBorelTwoPointSetInPlane : Prop :=
  ∃ S : Set (ℝ × ℝ), IsBorelSet S ∧
    ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0) →
      #((S ∩ {p : ℝ × ℝ | a * p.1 + b * p.2 = c} : Set (ℝ × ℝ))) = (2 : Cardinal.{0})

/-- Section 7.6 (general Borel `n`-point set problem): does there exist `n ≥ 2` and a Borel subset
of `ℝ × ℝ` intersecting every straight line in exactly `n` points?
[hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama), Sec. 7.6, p. 387;
Type A (ZFC)]. -/
def ExistsBorelNPointSetInPlane : Prop :=
  ∃ (n : ℕ) (S : Set (ℝ × ℝ)), 2 ≤ n ∧ IsBorelSet S ∧
    ∀ a b c : ℝ, (a ≠ 0 ∨ b ≠ 0) →
      #((S ∩ {p : ℝ × ℝ | a * p.1 + b * p.2 = c} : Set (ℝ × ℝ))) = (n : Cardinal.{0})

/-- Problem 7.16 (Charalambous): for every triple of integers `(l, m, n)` with `0 ≤ l ≤ n` and
`1 ≤ m ≤ n`, does there exist in ZFC a paracompact Hausdorff space `X` with `ind(X) = l`,
`dim(X) = m`, and `Ind(X) = n`? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 8
(Dydak–Koyama), Problem 7.16, pp. 388–389; Type A (ZFC)]. -/
def CharalambousParacompactTripleDimensionsZfc : Prop :=
  ∀ l m n : ℕ, l ≤ n → 1 ≤ m → m ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      ParacompactSpace X ∧ T2Space X ∧
      SmallInductiveDimLe l X ∧ (∀ k : ℕ, k < l → ¬ SmallInductiveDimLe k X) ∧
      CoveringDimLe m X ∧ (∀ k : ℕ, k < m → ¬ CoveringDimLe k X) ∧
      LargeInductiveDimLe n X ∧ (∀ k : ℕ, k < n → ¬ LargeInductiveDimLe k X)

/-- After Problem 7.16 (zero-dimensional paracompact reduction in ZFC): for every `n ≥ 1`, does
there exist in ZFC a paracompact Hausdorff space `X` with `ind(X) = 0` and
`dim(X) = Ind(X) = n`? [hart-van-mill-simon-2014-recent-progress-iii, Ch. 8 (Dydak–Koyama),
p. 389; Type A (ZFC)]. -/
def ZfcParacompactIndZeroDimEqLargeIndN : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      ParacompactSpace X ∧ T2Space X ∧
      SmallInductiveDimLe 0 X ∧
      CoveringDimLe n X ∧ ¬ CoveringDimLe (n - 1) X ∧
      LargeInductiveDimLe n X ∧ ¬ LargeInductiveDimLe (n - 1) X

end TopologyByExample.OpenProblems.RecentProgress3Part1

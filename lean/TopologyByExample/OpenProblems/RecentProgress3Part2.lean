/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Open Pure-Topology Problems from *Recent Progress in General Topology III* (Part 2)

This module exhaustively formalizes the genuinely open pure-topology problems from Part 2
(pp. 451--898) of *Recent Progress in General Topology III* (K. P. Hart, J. van Mill, and
P. Simon, eds., Atlantis Press, 2014; `hart-van-mill-simon-2014-recent-progress-iii`):

* **Glasner--Megrelishvili** (pp. 456--466): Banach-space and Hilbert-space representations of
  Polish, abelian, and free topological groups.
* **Gruenhage** (pp. 474--506): generalized metrizable spaces, regular `G_δ`- and zero-set
  diagonals, weakly continuously Urysohn spaces, `C_k(X)` for Polish `X`, local `m_i`-spaces
  (Japanese / weakly Japanese), `μ`-spaces, almost resolvability of monotonically normal spaces,
  monotone monolithicity, Noetherian type and Noetherian bases, `dis(X)` and `m(X)`.
* **Gutev** (pp. 535--579): weak and Vietoris selections, Sorgenfrey well-orderability,
  zero-selections, selection topologies (`wDS`, `DS`, `CWS`), Purisch reductions, and proximal,
  Ball, Ball-proximal, and Wijsman hyperspace selections.
* **Hoehn--Oversteegen--Tymchatyn** (pp. 580--599): non-planar homogeneous tree-like continua,
  span zero on hereditarily indecomposable continua, Cantor products in the plane, planar fixed
  points for negatively oriented branched coverings and composant-preserving maps, and the MLC and
  arcwise-connectedness problems for the Mandelbrot set.
* **Hrušák** (pp. 601--637): `⁺`-Ramsey, weakly tight, `K`-maximal, and `K`-uniform MAD families,
  strongly maximal eventually different families, pseudocompact hyperspaces of Mrówka--Isbell
  spaces, `C(F(𝒜))` Banach decompositions and isomorphisms, compact sequential order bounds,
  countable Fréchet spaces of uncountable `π`-weight, and `𝔞⁺(ℵ₁)`.
* **Repovš--Semenov** (pp. 708--745): `G_δ`-selection characterization of `C`-spaces, weak
  infinite-dimensionality versus selective screenability, non-locally-convex absolute selectors
  (including `ℓ^{1/2}`), reflexive Choban--Gutev--Nedev selections, and Minkowski-sum splittings.
* **Sakai--Scheepers** (pp. 747--795): cardinality of `T₁` Rothberger spaces, metrizable
  `γ`-spaces of size `𝔭`, Gerlits--Nagy `(σ)`-spaces, Reznichenko and Pytkeev `ω`-cover
  characterizations, Scheepers's `wQN` conjecture, property `(USC)_s`, productively Lindelöf
  spaces, and products of selectively screenable (`C`-) spaces.
* **Szeptycki--Yajima** (pp. 797--818): directed cushioned refinements, base-paracompactness,
  D-spaces and dual discreteness, locally compact first-countable and sequentially linearly
  Lindelöf spaces, subnormal products, rectangular paracompact products, ordinal subspaces,
  `Σ`-products of Lašnev, `β`-, and `C`-scattered spaces, `Σ#`-products, and base-point
  dependence of `Σ`- and `σ`-products.
* **Tkachenko** (pp. 820--874): countably compact and initially `ℵ₁`-compact paratopological
  groups, Lindelöf `P`-space and feebly compact / countably complete semitopological groups,
  compact `G_δ` subsets, Lindelöf `Σ` associated groups, shift meagreness, subgroup closures,
  2-pseudocompact extensions, narrowness vs. cellularity, closures of `G_δ`-unions, cardinality
  of Lindelöf semitopological groups, products of feebly bounded sets, Hausdorff number and
  index of regularity under open homomorphisms, submetrizability and Dieudonné completeness.

Non-pure-topology chapters (Kawamura's geometric topology and Oprocha--Zhang's dynamics),
duplicates of the existing 744-problem catalogue, problems resolved in the volume's own "Added in
proof" notes (Tkachenko Problems 5.6, 6.8, and 6.18), and 2014--2026 solved landmarks (including
Hoehn--Oversteegen 2016 on homogeneous plane continua, Banakh--Ravsky 2014/2017 on regular
paratopological groups, Horowitz--Shelah 2016 and Schrittesser 2018 on Borel/closed maximal
eventually different families and cofinitary groups, Zdomskyy 2018 on products of Menger spaces
in the Miller model, Peng 2023 on the Scheepers diagram, and Hrušák--Ramos-García 2014/2020 on
Malykhin's problem) are excluded.

Every auxiliary helper predicate is declared as an `abbrev`, so every `def` in this module
corresponds one-to-one with a curated open problem of type `Prop`, with explicit standing
hypotheses, no unfinished proofs, and zero custom axioms.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory
open scoped Cardinal

namespace TopologyByExample.OpenProblems.RecentProgress3Part2

universe u v

/-! ### Auxiliary Predicates (`abbrev`) -/

/-- A real Banach space `V` is *reflexive* if canonical evaluation into its bidual is surjective. -/
abbrev IsReflexiveBanach (V : Type u) [NormedAddCommGroup V] [NormedSpace ℝ V] : Prop :=
  CompleteSpace V ∧ ∀ Φ : (V →L[ℝ] ℝ) →L[ℝ] ℝ, ∃ x : V, ∀ f : V →L[ℝ] ℝ, Φ f = f x

/-- A real Banach space `V` is *Rosenthal* if it contains no isomorphic copy of `ℓ¹`. -/
abbrev IsRosenthalBanach (V : Type u) [NormedAddCommGroup V] [NormedSpace ℝ V] : Prop :=
  CompleteSpace V ∧
  ¬ ∃ (e : ℕ → V) (c C : ℝ), 0 < c ∧ 0 < C ∧
    ∀ (n : ℕ) (a : Fin n → ℝ),
      c * (Finset.univ : Finset (Fin n)).sum (fun i => |a i|) ≤
        ‖(Finset.univ : Finset (Fin n)).sum (fun i => a i • e i.val)‖ ∧
      ‖(Finset.univ : Finset (Fin n)).sum (fun i => a i • e i.val)‖ ≤
        C * (Finset.univ : Finset (Fin n)).sum (fun i => |a i|)

/-- A real Banach space `V` is *Asplund* if every separable closed subspace has separable dual. -/
abbrev IsAsplundBanach (V : Type u) [NormedAddCommGroup V] [NormedSpace ℝ V] : Prop :=
  CompleteSpace V ∧
  ∀ (W : Type u) [NormedAddCommGroup W] [NormedSpace ℝ W]
    (i : W →L[ℝ] V), CompleteSpace W → (∀ x : W, ‖i x‖ = ‖x‖) → SeparableSpace W →
      SeparableSpace (W →L[ℝ] ℝ)

/-- A real Banach space `H` is a *Hilbert space* (Jordan--von Neumann parallelogram law). -/
abbrev IsRealHilbertSpace (H : Type u) [NormedAddCommGroup H] : Prop :=
  CompleteSpace H ∧ ∀ x y : H, ‖x + y‖ ^ 2 + ‖x - y‖ ^ 2 = 2 * (‖x‖ ^ 2 + ‖y‖ ^ 2)

/-- A map `T : V → V` is a *surjective linear isometry* of a real normed space `V`. -/
abbrev IsLinearIsometry {V : Type u} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (T : V → V) : Prop :=
  (∀ x y : V, T (x + y) = T x + T y) ∧
  (∀ (c : ℝ) (x : V), T (c • x) = c • T x) ∧
  (∀ x : V, ‖T x‖ = ‖x‖) ∧ Bijective T

/-- A *strongly continuous isometric representation* of a topological group `G` on `V`. -/
abbrev IsStronglyContIsoRep (G : Type u) [Group G] [TopologicalSpace G]
    (V : Type u) [NormedAddCommGroup V] [NormedSpace ℝ V] (π : G → V → V) : Prop :=
  (∀ g : G, IsLinearIsometry (π g)) ∧
  (∀ x : V, π 1 x = x) ∧
  (∀ g h : G, ∀ x : V, π (g * h) x = π g (π h x)) ∧
  (∀ x : V, Continuous (fun g : G => π g x))

/-- A strongly continuous isometric representation `π` of `G` on `V` is a *topological group
embedding* into `Iso(V)` with the strong operator topology. -/
abbrev IsSotIsoEmbedding (G : Type u) [Group G] [TopologicalSpace G]
    (V : Type u) [NormedAddCommGroup V] [NormedSpace ℝ V] (π : G → V → V) : Prop :=
  IsStronglyContIsoRep G V π ∧ Injective π ∧
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ (F : Finset V) (ε : ℝ), 0 < ε ∧
      ∀ g : G, (∀ v ∈ F, ‖π g v - v‖ < ε) → g ∈ U

/-- A topological group `G` is *Rosenthal representable* (embeds strongly in `Iso(V)` for some
Rosenthal Banach space `V`). -/
abbrev IsRosenthalRepresentable (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V)
    (π : G → V → V), IsRosenthalBanach V ∧ IsSotIsoEmbedding G V π

/-- A topological group `G` is *reflexively representable*. -/
abbrev IsReflexivelyRepresentable (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V)
    (π : G → V → V), IsReflexiveBanach V ∧ IsSotIsoEmbedding G V π

/-- A topological group `G` is *Asplund representable*. -/
abbrev IsAsplundRepresentable (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V)
    (π : G → V → V), IsAsplundBanach V ∧ IsSotIsoEmbedding G V π

/-- A topological group `G` is *Hilbert representable*. -/
abbrev IsHilbertRepresentable (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : NormedSpace ℝ H)
    (π : G → H → H), IsRealHilbertSpace H ∧ IsSotIsoEmbedding G H π

/-- A topological group `G` is the *Markov free topological group* `F(X)` over a Tychonoff space
`X`. -/
abbrev IsFreeTopGroupOf (X : Type) [TopologicalSpace X] (G : Type) [Group G]
    [TopologicalSpace G] : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧
  ∃ η : X → G, IsEmbedding η ∧
    ∀ (H : Type) [Group H] [TopologicalSpace H], IsTopologicalGroup H → T2Space H →
      ∀ f : X → H, Continuous f → ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (η x) = f x

/-- The Hilbert cube `[0, 1]^ℕ`. -/
abbrev HilbertCube : Type :=
  ℕ → Set.Icc (0 : ℝ) 1

/-- The compact-open topology on `Homeo(Q)` of the Hilbert cube `Q`. -/
abbrev hilbertCubeHomeoTopology : TopologicalSpace (HilbertCube ≃ₜ HilbertCube) :=
  TopologicalSpace.induced
    (fun h : HilbertCube ≃ₜ HilbertCube => (⟨h, h.continuous⟩ : C(HilbertCube, HilbertCube)))
    ContinuousMap.compactOpen

/-- A space `X` has a *zero-set diagonal* if its diagonal is a zero set in `X × X`. -/
abbrev HasZeroSetDiagonal (X : Type u) [TopologicalSpace X] : Prop :=
  IsZeroSet {p : X × X | p.1 = p.2}

/-- A Hausdorff space `X` is *weakly continuously Urysohn (wcU)* (Zenor--Gruenhage). -/
abbrev IsWeaklyContinuouslyUrysohn (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧
  ∃ η : {p : X × X // p.1 ≠ p.2} × X → ℝ, Continuous η ∧
    ∀ p : {p : X × X // p.1 ≠ p.2}, η (p, p.val.1) = 0 ∧ η (p, p.val.2) = 1

/-- A Hausdorff space `X` is *continuously Urysohn (cU)* (Stepanova). -/
abbrev IsContinuouslyUrysohn (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧
  ∃ η : {p : X × X // p.1 ≠ p.2} → C(X, ℝ),
    (∀ p, ∃ M : ℝ, ∀ x : X, |η p x| ≤ M) ∧
    (∀ p, η p p.val.1 ≠ η p p.val.2) ∧
    ∀ (p : {p : X × X // p.1 ≠ p.2}) (ε : ℝ), 0 < ε →
      ∃ U : Set {q : X × X // q.1 ≠ q.2}, IsOpen U ∧ p ∈ U ∧
        ∀ q ∈ U, ∀ x : X, |η q x - η p x| < ε

/-- A space `X` is a *`μ`-space* (Nagami) if it embeds into a countable product of paracompact
Hausdorff spaces each a countable union of closed metrizable subspaces. -/
abbrev IsMuSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (Y : ℕ → Type u) (_ : ∀ n, TopologicalSpace (Y n)) (e : X → ∀ n, Y n),
    IsEmbedding e ∧
    ∀ n, ParacompactSpace (Y n) ∧ T2Space (Y n) ∧
      ∃ F : ℕ → Set (Y n), (∀ k, IsClosed (F k) ∧ MetrizableSpace (F k)) ∧ ⋃ k, F k = univ

/-- A space `X` is an *`m₁`-space* (Japanese, Buck / Dow--Martínez--Tkachuk) if every point has a
closure-preserving open neighborhood base. -/
abbrev IsLocalM1Space (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ (ι : Type u) (B : ι → Set X),
    IsClosurePreserving B ∧ (∀ i, IsOpen (B i) ∧ x ∈ B i) ∧
    ∀ U : Set X, IsOpen U → x ∈ U → ∃ i, B i ⊆ U

/-- A space `X` is an *`m₂`-space* (weakly Japanese) if every point has a closure-preserving
local quasi-base. -/
abbrev IsLocalM2Space (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ (ι : Type u) (B : ι → Set X),
    IsClosurePreserving B ∧ (∀ i, x ∈ interior (B i)) ∧
    ∀ U : Set X, IsOpen U → x ∈ U → ∃ i, B i ⊆ U

/-- A space `X` is an *`m₃`-space* (Buck) if it is `T₁` and every point has a cushioned local
pair-base. -/
abbrev IsLocalM3Space (X : Type u) [TopologicalSpace X] : Prop :=
  T1Space X ∧
  ∀ x : X, ∃ (ι : Type u) (P₁ P₂ : ι → Set X),
    (∀ i, x ∈ interior (P₁ i) ∧ P₁ i ⊆ P₂ i) ∧
    (∀ J : Set ι, closure (⋃ i ∈ J, P₁ i) ⊆ ⋃ i ∈ J, P₂ i) ∧
    ∀ U : Set X, IsOpen U → x ∈ U → ∃ i, P₂ i ⊆ U

/-- A space `X` is *crowded* if it has no isolated points. -/
abbrev IsCrowdedSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ¬ IsOpen ({x} : Set X)

/-- A space `X` is *almost `κ`-resolvable* if it admits `κ` dense subsets whose pairwise
intersections are nowhere dense. -/
abbrev IsAlmostKappaResolvable (X : Type u) [TopologicalSpace X] (κ : Type v) : Prop :=
  ∃ D : κ → Set X, (∀ i, Dense (D i)) ∧ ∀ i j, i ≠ j → IsNowhereDense (D i ∩ D j)

/-- A space `X` is *monotonically monolithic* (Gruenhage / Tkachuk). -/
abbrev IsMonotonicallyMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ N : Set X → Set (Set X),
    (∀ A : Set X, #(N A) ≤ max ℵ₀ #A ∧
      ∀ U : Set X, IsOpen U → ∀ x ∈ closure A ∩ U, ∃ B ∈ N A, x ∈ B ∧ B ∩ closure A ⊆ U) ∧
    ∀ A B : Set X, A ⊆ B → N A ⊆ N B

/-- The *Noetherian type* `Nt(X)` of a topological space `X`. -/
noncomputable abbrev noetherianType (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ℵ₀ ≤ κ ∧
    ∃ B : Set (Set X), IsTopologicalBasis B ∧
      ∀ U ∈ B, #({V : Set X | V ∈ B ∧ U ⊆ V} : Set (Set X)) < κ}

/-- A space `X` has a *van Douwen Noetherian base* if it admits a basis with no infinite strictly
increasing chain. -/
abbrev HasVanDouwenNoetherianBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ¬ ∃ s : ℕ → Set X, (∀ n, s n ∈ B) ∧ ∀ n, s n ⊂ s (n + 1)

/-- A cardinal `κ : Cardinal.{0}` is *strongly inaccessible* (uncountable, regular, strong
limit). -/
abbrev IsStronglyInaccessible (κ : Cardinal.{0}) : Prop :=
  ℵ₀ < κ ∧
  (∀ (X : Type), #X = κ → ∀ (ι : Type) (A : ι → Set X),
    #ι < κ → (∀ i, #(A i) < κ) → #((⋃ i, A i : Set X)) < κ) ∧
  ∀ μ : Cardinal.{0}, μ < κ → (2 : Cardinal.{0}) ^ μ < κ

/-- The *discrete covering number* `dis(X)`: minimum number of discrete subspaces covering `X`. -/
noncomputable abbrev discreteCoverNum (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ (ι : Type u) (D : ι → Set X),
    #ι = κ ∧ (∀ i, IsDiscrete (D i)) ∧ ⋃ i, D i = univ}

/-- The *dispersion character* `Δ(X)`: minimum cardinality of a nonempty open subset of `X`. -/
noncomputable abbrev dispersionChar (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ #U = κ}

/-- The *metrizability number* `m(X)`: minimum number of metrizable subspaces covering `X`. -/
noncomputable abbrev metrizabilityNum (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ (ι : Type u) (M : ι → Set X),
    #ι = κ ∧ (∀ i, MetrizableSpace (M i)) ∧ ⋃ i, M i = univ}

/-- A space `X` is *`σ`-metacompact* if every open cover has a `σ`-point-finite open refinement. -/
abbrev IsSigmaMetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ∀ x : X, {V ∈ 𝒱 n | x ∈ V}.Finite) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- A space `X` is a *LOTS* if its topology is the order topology of some linear order. -/
abbrev IsLots (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X, @OrderTopology X t o.toPreorder

/-- A space `X` is homeomorphic to an *ordinal space* if it is a well-ordered LOTS. -/
abbrev IsOrdinalSpace (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ (o : LinearOrder X) (_ : @WellFoundedLT X o.toLT), @OrderTopology X t o.toPreorder

/-- A space `X` has a *continuous Vietoris selection* on `ℱ(X)`. -/
abbrev HasVietorisSelection (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ s : VietorisHyperspace X → X, Continuous s ∧ ∀ F : VietorisHyperspace X, s F ∈ F.val

/-- The Vietoris hyperspace `𝒞(X)` of nonempty compact closed subsets of `X`. -/
abbrev CompactSubsetHyperspace (X : Type u) [TopologicalSpace X] : Type u :=
  {K : VietorisHyperspace X // IsCompact K.val}

/-- The Vietoris hyperspace `[X]^n` of exact `n`-element closed subsets of `X`. -/
abbrev ExactNSubsetSpace (X : Type u) [TopologicalSpace X] (n : ℕ) : Type u :=
  {K : VietorisHyperspace X // K.val.Finite ∧ K.val.ncard = n}

/-- `X` admits a continuous Vietoris selection on `𝒞(X)`. -/
abbrev HasCompactSelection (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ s : CompactSubsetHyperspace X → X, Continuous s ∧ ∀ K, s K ∈ K.val.val

/-- `X` admits a continuous Vietoris selection on `ℱ_n(X)`. -/
abbrev HasSymProdSelection (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∃ s : SymmetricProductSpace X n → X, Continuous s ∧ ∀ K, s K ∈ K.val.val

/-- `X` admits a continuous Vietoris selection on `[X]^n`. -/
abbrev HasExactNSelection (X : Type u) [TopologicalSpace X] (n : ℕ) : Prop :=
  ∃ s : ExactNSubsetSpace X n → X, Continuous s ∧ ∀ K, s K ∈ K.val.val

/-- A space `X` is *Sorgenfrey well-ordered* (Gutev--Nogura). -/
abbrev IsSorgenfreyWellOrdered (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X,
    (∀ a : X, IsOpen {y : X | o.lt y a} ∧ IsOpen {y : X | o.lt a y}) ∧
    (∀ F : Set X, IsClosed F → F.Nonempty → ∃ m ∈ F, ∀ x ∈ F, o.le m x) ∧
    ∀ x : X, (∃ w : X, o.lt x w) → ∀ V : Set X, IsOpen V → x ∈ V →
      ∃ y : X, o.lt x y ∧ ∀ z : X, o.le x z → o.lt z y → z ∈ V

/-- A space `X` is *topologically well-subordered* if it embeds into a LOTS so that every nonempty
closed subset of `X` has a minimum element. -/
abbrev IsTopologicallyWellSubordered (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type u) (tY : TopologicalSpace Y) (o : LinearOrder Y) (e : X → Y),
    @OrderTopology Y tY o.toPreorder ∧ @IsEmbedding X Y _ tY e ∧
    ∀ F : Set X, IsClosed F → F.Nonempty → ∃ m ∈ F, ∀ x ∈ F, o.le (e m) (e x)

/-- A space `X` has a *continuous zero-selection* for `ℱ(X)`. -/
abbrev HasZeroSelection (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ s : VietorisHyperspace X → X, Continuous s ∧
    ∀ F : VietorisHyperspace X, s F ∈ F.val ∧ ∃ U : Set X, IsOpen U ∧ F.val ∩ U = {s F}

/-- A multivalued map `Φ : Y → ℱ(X)` is *upper semicontinuous (u.s.c.)*. -/
abbrev IsUscMulti {Y : Type u} {X : Type v} [TopologicalSpace Y] [TopologicalSpace X]
    (Φ : Y → VietorisHyperspace X) : Prop :=
  ∀ U : Set X, IsOpen U → IsOpen {y : Y | (Φ y).val ⊆ U}

/-- A multivalued map `Φ : Y → ℱ(X)` is *lower semicontinuous (l.s.c.)*. -/
abbrev IsLscMulti {Y : Type u} {X : Type v} [TopologicalSpace Y] [TopologicalSpace X]
    (Φ : Y → VietorisHyperspace X) : Prop :=
  ∀ U : Set X, IsOpen U → IsOpen {y : Y | ((Φ y).val ∩ U).Nonempty}

/-- A map `f : X × X → X` is a *weak selection* (symmetric, `f(x, y) ∈ {x, y}`). -/
abbrev IsWeakSelectionMap {X : Type u} (f : X × X → X) : Prop :=
  (∀ x y : X, f (x, y) = f (y, x)) ∧ ∀ x y : X, f (x, y) = x ∨ f (x, y) = y

/-- The selection topology `𝒯_{≤_f}` generated by strict `f`-rays of a weak selection `f`. -/
abbrev selectionTopology {X : Type u} (f : X × X → X) : TopologicalSpace X :=
  TopologicalSpace.generateFrom
    ({S | ∃ x : X, S = {y : X | y ≠ x ∧ f (y, x) = y}} ∪
     {S | ∃ x : X, S = {y : X | y ≠ x ∧ f (x, y) = x}})

/-- A space `X` has a *properly continuous weak selection* (Gutev--Nogura). -/
abbrev HasProperlyContWeakSelection (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ f : X × X → X, IsWeakSelectionMap f ∧ t ≤ selectionTopology f ∧
    @Continuous (X × X) X
      (@instTopologicalSpaceProd X X (selectionTopology f) (selectionTopology f))
      (selectionTopology f) f

/-- A space `X` has a *separately continuous weak selection*. -/
abbrev HasSeparatelyContWeakSelection (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ f : X × X → X, IsWeakSelectionMap f ∧
    (∀ x : X, Continuous (fun y : X => f (x, y))) ∧
    (∀ y : X, Continuous (fun x : X => f (x, y)))

/-- A space `X` is *weakly determined by selections (`wDS`)*. -/
abbrev IsWdsSpace (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ f : X × X → X, IsWeakSelectionMap f ∧ t = selectionTopology f

/-- A space `X` is *determined by selections (`DS`)*. -/
abbrev IsDsSpace (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ f : X × X → X, IsWeakSelectionMap f ∧ Continuous f ∧ t = selectionTopology f

/-- A space `X` is a *`CWS`-space* of `cws`-number at most `κ` (topology equals the supremum of
at most `κ` selection topologies of continuous weak selections). -/
abbrev IsCwsSpaceWithCardLe (X : Type u) [t : TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  ∃ (ι : Type u) (f : ι → X × X → X), #ι ≤ κ ∧
    (∀ i, IsWeakSelectionMap (f i) ∧ Continuous (f i)) ∧
    t = TopologicalSpace.generateFrom
      (⋃ i : ι, {U : Set X | @IsOpen X (selectionTopology (f i)) U})

/-- A subset `A ⊆ X` of a metric space is *`d`-clopen* if `dist(A, Aᶜ) > 0`. -/
abbrev IsMetricDClopen {X : Type u} [MetricSpace X] (A : Set X) : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∀ a ∈ A, ∀ b ∉ A, ε ≤ dist a b

/-- A metric space `(X, d)` is *totally `d`-disconnected* if distinct points are separated by a
`d`-clopen set. -/
abbrev IsTotallyDDisconnected (X : Type u) [MetricSpace X] : Prop :=
  ∀ x y : X, x ≠ y → ∃ A : Set X, IsMetricDClopen A ∧ x ∈ A ∧ y ∉ A

/-- The *`d`-proximal hyperspace topology* `τ_{Δ(d)}` on `ℱ(X)`. -/
abbrev proximalHyperTopology (X : Type u) [MetricSpace X] :
    TopologicalSpace (VietorisHyperspace X) :=
  TopologicalSpace.generateFrom
    ({S | ∃ U : Set X, IsOpen U ∧ S = {F : VietorisHyperspace X | (F.val ∩ U).Nonempty}} ∪
     {S | ∃ U : Set X, IsOpen U ∧
       S = {F : VietorisHyperspace X | ∃ ε : ℝ, 0 < ε ∧ ∀ a ∈ F.val, ∀ b ∉ U, ε ≤ dist a b}})

/-- A set `K ⊆ X` is a *finite union of closed balls* in `(X, d)`. -/
abbrev IsFiniteUnionClosedBalls {X : Type u} [MetricSpace X] (K : Set X) : Prop :=
  ∃ (n : ℕ) (c : Fin n → X) (r : Fin n → ℝ),
    (∀ i, 0 ≤ r i) ∧ K = ⋃ i : Fin n, {y : X | dist y (c i) ≤ r i}

/-- The *`d`-Ball hyperspace topology* `τ_{B(d)}` on `ℱ(X)`. -/
abbrev ballHyperTopology (X : Type u) [MetricSpace X] :
    TopologicalSpace (VietorisHyperspace X) :=
  TopologicalSpace.generateFrom
    ({S | ∃ U : Set X, IsOpen U ∧ S = {F : VietorisHyperspace X | (F.val ∩ U).Nonempty}} ∪
     {S | ∃ U : Set X, IsOpen U ∧ IsFiniteUnionClosedBalls Uᶜ ∧
       S = {F : VietorisHyperspace X | F.val ⊆ U}})

/-- The *`d`-Ball proximal hyperspace topology* `τ_{ΔB(d)}` on `ℱ(X)`. -/
abbrev ballProximalHyperTopology (X : Type u) [MetricSpace X] :
    TopologicalSpace (VietorisHyperspace X) :=
  TopologicalSpace.generateFrom
    ({S | ∃ U : Set X, IsOpen U ∧ S = {F : VietorisHyperspace X | (F.val ∩ U).Nonempty}} ∪
     {S | ∃ U : Set X, IsOpen U ∧ IsFiniteUnionClosedBalls Uᶜ ∧
       S = {F : VietorisHyperspace X | ∃ ε : ℝ, 0 < ε ∧ ∀ a ∈ F.val, ∀ b ∉ U, ε ≤ dist a b}})

/-- The *Wijsman hyperspace topology* `τ_{W(d)}` on `ℱ(X)`. -/
noncomputable abbrev wijsmanHyperTopology (X : Type u) [MetricSpace X] :
    TopologicalSpace (VietorisHyperspace X) :=
  TopologicalSpace.generateFrom
    {S | ∃ (x : X) (W : Set ℝ), IsOpen W ∧
      S = {F : VietorisHyperspace X | sInf {r : ℝ | ∃ y ∈ F.val, r = dist x y} ∈ W}}

/-- A metric continuum `X` is *tree-like* if every finite open cover is refined by a finite open
cover whose nerve is a tree. -/
abbrev IsTreeLikeContinuum (X : Type u) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧
  ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
    ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
      (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
      (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
      (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
        p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
        ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
      {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1

/-- A metric continuum `X` has *span zero* (Lelek) if for every metric continuum `C` and continuous
maps `f, g : C → X` with `range f = range g`, there exists `p : C` with `f p = g p`. -/
abbrev HasSpanZero (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧
  ∀ (C : Type) [TopologicalSpace C], IsMetricContinuum C →
    ∀ f g : C → X, Continuous f → Continuous g → range f = range g → ∃ p : C, f p = g p

/-- The composant of a point `p : X` in a continuum `X`. -/
abbrev composantOf {X : Type u} [TopologicalSpace X] (p : X) : Set X :=
  {q : X | ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ K ≠ univ ∧ p ∈ K ∧ q ∈ K}

/-- Iterated quadratic polynomial `z ↦ z² + c` on `ℝ × ℝ` identified with `ℂ`. -/
abbrev quadIter (c : ℝ × ℝ) : ℕ → ℝ × ℝ
  | 0 => (0, 0)
  | n + 1 =>
      let z := quadIter c n
      (z.1 ^ 2 - z.2 ^ 2 + c.1, 2 * z.1 * z.2 + c.2)

/-- The *Mandelbrot set* `M₂ ⊆ ℝ × ℝ` of parameters `c` whose critical orbit is bounded. -/
abbrev MandelbrotSet : Set (ℝ × ℝ) :=
  {c : ℝ × ℝ | ∃ M : ℝ, ∀ n : ℕ, (quadIter c n).1 ^ 2 + (quadIter c n).2 ^ 2 ≤ M}

/-- The ideal `ℐ(𝒜)` generated by finite unions of members of an AD family `𝒜` and finite sets. -/
abbrev IsInAdIdeal (𝒜 : Set (Set ℕ)) (X : Set ℕ) : Prop :=
  ∃ F : Finset (Set ℕ), (↑F : Set (Set ℕ)) ⊆ 𝒜 ∧ (X \ ⋃ a ∈ F, a).Finite

/-- The coideal `ℐ⁺(𝒜)` of sets not in `ℐ(𝒜)`. -/
abbrev IsInAdPositive (𝒜 : Set (Set ℕ)) (X : Set ℕ) : Prop :=
  ¬ IsInAdIdeal 𝒜 X

/-- The Katětov preorder `ℐ(𝒜) ≤_K ℐ(ℬ)` between ideals of AD families on `ℕ`. -/
abbrev IsKatetovBelowAd (𝒜 ℬ : Set (Set ℕ)) : Prop :=
  ∃ f : ℕ → ℕ, ∀ X : Set ℕ, IsInAdIdeal 𝒜 X → IsInAdIdeal ℬ (f ⁻¹' X)

/-- A MAD family `𝒜` is *weakly tight* if every sequence in `ℐ⁺(𝒜)` has an element of `ℐ(𝒜)`
meeting infinitely many terms in an infinite set. -/
abbrev IsWeaklyTightMAD (𝒜 : Set (Set ℕ)) : Prop :=
  IsMADFamily 𝒜 ∧
  ∀ I : ℕ → Set ℕ, (∀ n, IsInAdPositive 𝒜 (I n)) →
    ∃ A : Set ℕ, IsInAdIdeal 𝒜 A ∧ {n : ℕ | (A ∩ I n).Infinite}.Infinite

/-- A MAD family `𝒜` is *tight* (`ℵ₀`-MAD) if every sequence in `ℐ⁺(𝒜)` has an element of `ℐ(𝒜)`
meeting every term in an infinite set. -/
abbrev IsTightMAD (𝒜 : Set (Set ℕ)) : Prop :=
  IsMADFamily 𝒜 ∧
  ∀ I : ℕ → Set ℕ, (∀ n, IsInAdPositive 𝒜 (I n)) →
    ∃ A : Set ℕ, IsInAdIdeal 𝒜 A ∧ ∀ n, (A ∩ I n).Infinite

/-- A MAD family `𝒜` is *`K`-maximal* if every MAD family `ℬ` with `𝒜 ≤_K ℬ` also satisfies
`ℬ ≤_K 𝒜`. -/
abbrev IsKatetovMaximalMAD (𝒜 : Set (Set ℕ)) : Prop :=
  IsMADFamily 𝒜 ∧ ∀ ℬ : Set (Set ℕ), IsMADFamily ℬ → IsKatetovBelowAd 𝒜 ℬ → IsKatetovBelowAd ℬ 𝒜

/-- A MAD family `𝒜` is *`K`-uniform* if `ℐ(𝒜 ↾ X) ≤_K ℐ(𝒜)` for every `X ∈ ℐ⁺(𝒜)`. -/
abbrev IsKatetovUniformMAD (𝒜 : Set (Set ℕ)) : Prop :=
  IsMADFamily 𝒜 ∧
  ∀ X : Set ℕ, IsInAdPositive 𝒜 X →
    ∃ f : ℕ → ℕ, ∀ Y : Set ℕ, IsInAdIdeal 𝒜 (Y ∩ X) → IsInAdIdeal 𝒜 (f ⁻¹' Y)

/-- An eventually different (ED) family `ℰ ⊆ ℕ → ℕ` is *strongly maximal* (Steprāns). -/
abbrev IsStronglyMaximalED (ℰ : Set (ℕ → ℕ)) : Prop :=
  (∀ f ∈ ℰ, ∀ g ∈ ℰ, f ≠ g → {n : ℕ | f n = g n}.Finite) ∧
  ∀ f : ℕ → ℕ → ℕ,
    (∀ i : ℕ, ∀ F : Finset (ℕ → ℕ), (↑F : Set (ℕ → ℕ)) ⊆ ℰ →
      {n : ℕ | ∀ g ∈ F, f i n ≠ g n}.Infinite) →
    ∃ g ∈ ℰ, ∀ i : ℕ, {n : ℕ | g n = f i n}.Infinite

/-- The Mrówka--Isbell topology on `ℕ ⊕ A` associated to an almost disjoint family `A`. -/
abbrev psiTopology (A : Set (Set ℕ)) : TopologicalSpace (ℕ ⊕ A) :=
  TopologicalSpace.generateFrom
    ({S | ∃ n : ℕ, S = {Sum.inl n}} ∪
     {S | ∃ (a : A) (F : Finset ℕ),
       S = insert (Sum.inr a) (Sum.inl '' (a.val \ (F : Set ℕ)))})

/-- Bounded linear operator between spaces `C(K, ℝ)` and `C(L, ℝ)` in the supremum norm. -/
abbrev IsBoundedLinearCK {K : Type u} [TopologicalSpace K] {L : Type v} [TopologicalSpace L]
    (T : C(K, ℝ) → C(L, ℝ)) : Prop :=
  (∀ f g : C(K, ℝ), ∀ y : L,
    T ⟨fun x => f x + g x, f.continuous.add g.continuous⟩ y = T f y + T g y) ∧
  (∀ (c : ℝ) (f : C(K, ℝ)) (y : L),
    T ⟨fun x => c * f x, (continuous_const : Continuous fun _ : K => c).mul f.continuous⟩ y =
      c * T f y) ∧
  ∃ M : ℝ, 0 ≤ M ∧ ∀ (f : C(K, ℝ)) (r : ℝ), 0 ≤ r →
    (∀ x : K, |f x| ≤ r) → ∀ y : L, |T f y| ≤ M * r

/-- Banach-space isomorphism between `C(K, ℝ)` and `C(L, ℝ)`. -/
abbrev AreBanachIsomorphicCK (K : Type u) [TopologicalSpace K]
    (L : Type v) [TopologicalSpace L] : Prop :=
  ∃ (T : C(K, ℝ) → C(L, ℝ)) (S : C(L, ℝ) → C(K, ℝ)),
    IsBoundedLinearCK T ∧ IsBoundedLinearCK S ∧
    (∀ f : C(K, ℝ), S (T f) = f) ∧ (∀ g : C(L, ℝ), T (S g) = g)

/-- A subset `S` of a real vector space `Y` is *convex*. -/
abbrev IsRealConvex {Y : Type u} [AddCommGroup Y] [Module ℝ Y] (S : Set Y) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → (1 - t) • x + t • y ∈ S

/-- A topological space `X` is a *`C`-space* (selectively screenable, `S_c(𝒪, 𝒪)`). -/
abbrev IsCSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ) →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰 n, V ⊆ U) ∧ (𝒱 n).PairwiseDisjoint id) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- An open cover `𝒰` is *groupable* (`𝒪^{gp}`) if it partitions into finite subfamilies `ℱ_n`
such that each point belongs to `⋃₀ ℱ_n` for all but finitely many `n`. -/
abbrev IsGroupableOpenCover {X : Type u} [TopologicalSpace X] (𝒰 : Set (Set X)) : Prop :=
  IsOpenCover 𝒰 ∧
  ∃ ℱ : ℕ → Set (Set X),
    (∀ n, (ℱ n).Finite ∧ ℱ n ⊆ 𝒰) ∧ Pairwise (fun m n => Disjoint (ℱ m) (ℱ n)) ∧
    ⋃ n, ℱ n = 𝒰 ∧ ∀ x : X, {n : ℕ | x ∉ ⋃₀ ℱ n}.Finite

/-- An open `ω`-cover `𝒰` is *`ω`-groupable* (`Ω^{gp}`) if it partitions into finite subfamilies
`ℱ_n` such that every finite subset of `X` is contained in some member of `ℱ_n` for all but
finitely many `n`. -/
abbrev IsOmegaGroupableCover {X : Type u} [TopologicalSpace X] (𝒰 : Set (Set X)) : Prop :=
  IsOpenCover 𝒰 ∧ IsOmegaCover 𝒰 ∧
  ∃ ℱ : ℕ → Set (Set X),
    (∀ n, (ℱ n).Finite ∧ ℱ n ⊆ 𝒰) ∧ Pairwise (fun m n => Disjoint (ℱ m) (ℱ n)) ∧
    ⋃ n, ℱ n = 𝒰 ∧ ∀ F : Finset X, {n : ℕ | ¬ ∃ U ∈ ℱ n, (↑F : Set X) ⊆ U}.Finite

/-- A space `X` is a *`wQN`-space* (Bukovský--Recław--Repický) if every sequence of continuous
functions `X → ℝ` converging pointwise to `0` has a subsequence converging quasinormally to `0`. -/
abbrev IsWqnSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ f : ℕ → C(X, ℝ), (∀ x : X, Tendsto (fun n => f n x) atTop (𝓝 0)) →
    ∃ (k : ℕ → ℕ) (ε : ℕ → ℝ), StrictMono k ∧ (∀ n, 0 < ε n) ∧ Tendsto ε atTop (𝓝 0) ∧
      ∀ x : X, {n : ℕ | ε n ≤ |f (k n) x|}.Finite

/-- A subset `N ⊆ ℝ` has *Lebesgue measure zero* (covered by open intervals of arbitrarily small
total length). -/
abbrev IsLebesgueNull (N : Set ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε →
    ∃ a b : ℕ → ℝ, (∀ n, a n ≤ b n) ∧ N ⊆ ⋃ n, {x : ℝ | a n < x ∧ x < b n} ∧
      ∀ m : ℕ, (Finset.range m).sum (fun n => b n - a n) < ε

/-- A subset `X ⊆ ℝ` is a *Sierpiński set* if it is uncountable and meets every Lebesgue null set
in a countable set. -/
abbrev IsSierpinskiSet (X : Set ℝ) : Prop :=
  ¬ X.Countable ∧ ∀ N : Set ℝ, IsLebesgueNull N → (X ∩ N).Countable

/-- A space `X` is *productively Lindelöf* if `X × Y` is Lindelöf for every Lindelöf space `Y`. -/
abbrev IsProductivelyLindelof (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], LindelofSpace Y → LindelofSpace (X × Y)

/-- A space `X` is *submetacompact* (`θ`-refinable) if every open cover has a sequence of open
refinements such that every point has finite order in at least one refinement. -/
abbrev IsSubmetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 n = univ) ∧
      ∀ x : X, ∃ n, {V ∈ 𝒱 n | x ∈ V}.Finite

/-- A space `X` is *suborthocompact* if every open cover has a sequence of open refinements such
that for every point `x` the intersection of all sets containing `x` in some refinement is open. -/
abbrev IsSuborthocompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 n = univ) ∧
      ∀ x : X, ∃ n, IsOpen (⋂₀ {V ∈ 𝒱 n | x ∈ V})

/-- A space `X` is *subnormal* if any two disjoint closed sets are separated by disjoint `G_δ`
sets. -/
abbrev IsSubnormalSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
    ∃ G H : Set X, IsGδ G ∧ IsGδ H ∧ A ⊆ G ∧ B ⊆ H ∧ Disjoint G H

/-- A space `X` is *base-paracompact* (Porter) if it has a base `ℬ` of cardinality at most
`max ℵ₀ (topWeight X)` such that every open cover has a locally finite refinement `𝒱 ⊆ ℬ`. -/
abbrev IsBaseParacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ max ℵ₀ (topWeight X) ∧
    ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 ⊆ B, (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
        LocallyFinite (fun V : 𝒱 => V.val)

/-- A space `X` is *weakly `θ`-refinable* (Bennett--Lutzer). -/
abbrev IsWeaklyThetaRefinable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, ∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
      (⋃ n, ⋃₀ 𝒱 n = univ) ∧
      ∀ x : X, ∃ n, 0 < {V ∈ 𝒱 n | x ∈ V}.ncard ∧ {V ∈ 𝒱 n | x ∈ V}.Finite

/-- A space `X` is *sequentially linearly Lindelöf* (Kojman--Lubitch). -/
abbrev IsSequentiallyLinearlyLindelof (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (κ : Cardinal.{0}) (A : Set X), ℵ₀ < κ →
    (∀ (ι : Type) (S : ι → Set A), #ι < κ → (∀ i, #(S i) < κ) → #((⋃ i, S i : Set A)) < κ) →
    #A = κ → ∃ B ⊆ A, #B = κ ∧ ∃ x : X, ∀ U : Set X, IsOpen U → x ∈ U → #((B \ U : Set X)) < κ

/-- A product `X × Y` is *rectangular* (Pasynkov) if every finite cozero cover admits a
`σ`-locally-finite refinement by cozero rectangles `U ×ˢ V`. -/
abbrev IsRectangularProduct (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ (k : ℕ) (W : Fin k → Set (X × Y)), (∀ i, IsCozeroSet (W i)) → (⋃ i, W i = univ) →
    ∃ (ι : ℕ → Type u) (U : ∀ n, ι n → Set X) (V : ∀ n, ι n → Set Y),
      (∀ n, LocallyFinite (fun a : ι n => U n a ×ˢ V n a) ∧
        ∀ a : ι n, IsCozeroSet (U n a) ∧ IsCozeroSet (V n a) ∧
          ∃ i : Fin k, U n a ×ˢ V n a ⊆ W i) ∧
      ⋃ n, ⋃ a : ι n, U n a ×ˢ V n a = univ

/-- A space `X` is a *Lašnev space* (closed continuous Hausdorff image of a metrizable space). -/
abbrev IsLasnevSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧
  ∃ (M : Type u) (_ : TopologicalSpace M) (f : M → X),
    MetrizableSpace M ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f

/-- A space `X` is a *`β`-space* (Hodel) via a `g`-function. -/
abbrev IsBetaSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ g : ℕ → X → Set X, (∀ n x, IsOpen (g n x) ∧ x ∈ g n x) ∧
    ∀ (x : X) (s : ℕ → X), (∀ n, x ∈ g n (s n)) → ∃ y : X, MapClusterPt y atTop s

/-- A space `X` is *`C`-scattered* (Telgársky) if every nonempty closed subset has a point with a
compact relative neighborhood. -/
abbrev IsCScatteredSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → F.Nonempty →
    ∃ x ∈ F, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact (closure (F ∩ U))

/-- A space `X` is a *`Σ#`-space* (Michael--Okuyama) if it admits a compact cover `𝒞` and a
`σ`-closure-preserving closed `(mod 𝒞)`-network. -/
abbrev IsSigmaSharpSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (𝒞 : Set (Set X)) (ι : ℕ → Type u) (F : ∀ n, ι n → Set X),
    (∀ C ∈ 𝒞, IsCompact C) ∧ ⋃₀ 𝒞 = univ ∧
    (∀ n, IsClosurePreserving (F n) ∧ ∀ i, IsClosed (F n i)) ∧
    ∀ C ∈ 𝒞, ∀ U : Set X, IsOpen U → C ⊆ U → ∃ n i, C ⊆ F n i ∧ F n i ⊆ U

/-- The *`Σ`-product* of a family of spaces around a base point `s`. -/
abbrev SigmaProductSet {I : Type u} {X : I → Type u} (s : ∀ i, X i) : Set (∀ i, X i) :=
  {x : ∀ i, X i | {i : I | x i ≠ s i}.Countable}

/-- The *`σ`-product* of a family of spaces around a base point `s`. -/
abbrev SmallSigmaProductSet {I : Type u} {X : I → Type u} (s : ∀ i, X i) : Set (∀ i, X i) :=
  {x : ∀ i, X i | {i : I | x i ≠ s i}.Finite}

/-- A space `X` is *initially `κ`-compact* if every open cover of cardinality at most `κ` has a
finite subcover. -/
abbrev IsInitiallyKappaCompact (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ → #𝒰 ≤ κ →
    ∃ F : Finset (Set X), (↑F : Set (Set X)) ⊆ 𝒰 ∧ ⋃ U ∈ F, U = univ

/-- A subset `B ⊆ X` is *feebly bounded* in `X` if every locally finite family of open sets in `X`
has only finitely many members meeting `B`. -/
abbrev IsFeeblyBounded {X : Type u} [TopologicalSpace X] (B : Set X) : Prop :=
  ∀ (ι : Type u) (U : ι → Set X), (∀ i, IsOpen (U i)) → LocallyFinite U →
    {i : ι | (B ∩ U i).Nonempty}.Finite

/-- A space `X` is *feebly compact* if it is feebly bounded in itself. -/
abbrev IsFeeblyCompact (X : Type u) [TopologicalSpace X] : Prop :=
  IsFeeblyBounded (univ : Set X)

/-- A space `X` is *countably complete* (Frolík) if it has a countably complete sequence of open
bases. -/
abbrev IsCountablyCompleteSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X), (∀ n, IsTopologicalBasis (B n)) ∧
    ∀ (k : ℕ → ℕ) (U : ℕ → Set X), StrictMono k → (∀ n, U n ∈ B (k n)) →
      (∀ F : Finset ℕ, (⋂ n ∈ F, U n).Nonempty) → (⋂ n, U n).Nonempty

/-- The conjugate topology `t⁻¹` of a topology `t` on a group `G`, induced by inversion. -/
abbrev conjugateTopology {G : Type u} [Group G] (t : TopologicalSpace G) : TopologicalSpace G :=
  TopologicalSpace.induced (fun x : G => x⁻¹) t

/-- The associated topological group topology `t* = t ∨ t⁻¹` (join of `t` and `t⁻¹`). -/
abbrev associatedGroupTopology {G : Type u} [Group G] (t : TopologicalSpace G) :
    TopologicalSpace G :=
  TopologicalSpace.generateFrom
    ({U : Set G | @IsOpen G t U} ∪ {U : Set G | @IsOpen G (conjugateTopology t) U})

/-- A paratopological group `(G, t)` is *2-pseudocompact* (Arhangel'skii--Reznichenko / Ravsky). -/
abbrev IsTwoPseudocompact (G : Type u) [Group G] [t : TopologicalSpace G] : Prop :=
  (∀ U : ℕ → Set G, Antitone U → (∀ n, @IsOpen G t (U n) ∧ (U n).Nonempty) →
    (⋂ n, @closure G (conjugateTopology t) (U n)).Nonempty) ∧
  (∀ V : ℕ → Set G, Antitone V →
    (∀ n, @IsOpen G (conjugateTopology t) (V n) ∧ (V n).Nonempty) →
    (⋂ n, @closure G t (V n)).Nonempty)

/-- A paratopological group `G` is *saturated* if the inverse of every nonempty open set has
nonempty interior. -/
abbrev IsSaturatedParatopGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  IsParatopologicalGroup G ∧
  ∀ U : Set G, IsOpen U → U.Nonempty → (interior ((fun x : G => x⁻¹) '' U)).Nonempty

/-- A semitopological group `G` is *left meager* (resp. *right meager*) if `G = A · C`
(resp. `G = C · A`) for some nowhere dense `A` and countable `C`. -/
abbrev IsLeftMeagerGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (A C : Set G), IsNowhereDense A ∧ C.Countable ∧
    ∀ g : G, ∃ a ∈ A, ∃ c ∈ C, g = a * c

/-- A semitopological group `G` is *right meager* if `G = C · A` for some nowhere dense `A` and
countable `C`. -/
abbrev IsRightMeagerGroup (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (A C : Set G), IsNowhereDense A ∧ C.Countable ∧
    ∀ g : G, ∃ c ∈ C, ∃ a ∈ A, g = c * a

/-- The *index of narrowness* `In(G)` of a semitopological group `G` (minimum `κ` such that `G`
is both left and right `κ`-narrow). -/
noncomputable abbrev narrownessIndex (G : Type u) [Group G] [TopologicalSpace G] :
    Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ A : Set G, #A ≤ κ ∧
      (⋃ a ∈ A, (fun x => a * x) '' U = univ) ∧
      (⋃ a ∈ A, (fun x => x * a) '' U = univ)}

/-- The *Hausdorff number* `Hs(G)` of a Hausdorff semitopological group `G` (Tkachenko). -/
noncomputable abbrev hausdorffNumber (G : Type u) [Group G] [TopologicalSpace G] :
    Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ 𝒱 : Set (Set G), #𝒱 ≤ κ ∧ (∀ V ∈ 𝒱, IsOpen V ∧ (1 : G) ∈ V) ∧
      (⋂ V ∈ 𝒱, {z : G | ∃ x ∈ V, ∃ y ∈ V, z = x * y⁻¹}) ⊆ U}

/-- The *index of regularity* `Ir(G)` of a regular semitopological group `G` (Tkachenko). -/
noncomputable abbrev regularityIndex (G : Type u) [Group G] [TopologicalSpace G] :
    Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ (V : Set G) (𝒲 : Set (Set G)), IsOpen V ∧ (1 : G) ∈ V ∧ 𝒲.Nonempty ∧ #𝒲 ≤ κ ∧
      (∀ W ∈ 𝒲, IsOpen W ∧ (1 : G) ∈ W) ∧
      (⋂ W ∈ 𝒲, {z : G | ∃ x ∈ V, ∃ y ∈ W, z = x * y⁻¹}) ⊆ U}

/-- A Tychonoff space `X` is *Dieudonné complete* if it admits a complete compatible uniformity. -/
abbrev IsDieudonneComplete (X : Type u) [t : TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ u : UniformSpace X, u.toTopologicalSpace = t ∧ @CompleteSpace X u


/-! ## Section 1: Glasner & Megrelishvili — Banach-Space Representations of Topological Groups -/

/-- Every Polish topological group is Rosenthal representable
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.5, p. 457;
Type A (ZFC)]. Does every Polish topological group embed topologically and algebraically into
the linear isometry group `Iso(V)` (with the strong operator topology) of some Rosenthal Banach
space `V`? -/
def GlasnerMegrelishviliPolishGroupRosenthalRepresentable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → PolishSpace G → IsRosenthalRepresentable G

/-- The homeomorphism group of the Hilbert cube is Rosenthal representable
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.5 (universal
case), p. 457; Type A (ZFC)]. Does `Homeo([0, 1]^ℕ)` with the compact-open topology embed as a
topological group into `Iso(V)` (in the strong operator topology) for some Rosenthal Banach
space `V`? -/
def GlasnerMegrelishviliHomeoHilbertCubeRosenthalRepresentable : Prop :=
  ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V)
    (π : (HilbertCube ≃ₜ HilbertCube) → V → V),
    IsRosenthalBanach V ∧
    (∀ h, IsLinearIsometry (π h)) ∧
    (∀ x, π (Homeomorph.refl HilbertCube) x = x) ∧
    (∀ h₁ h₂ x, π (h₁.trans h₂) x = π h₂ (π h₁ x)) ∧
    (∀ x : V, @Continuous (HilbertCube ≃ₜ HilbertCube) V hilbertCubeHomeoTopology _
      (fun h => π h x)) ∧
    Injective π ∧
    ∀ U : Set (HilbertCube ≃ₜ HilbertCube),
      @IsOpen (HilbertCube ≃ₜ HilbertCube) hilbertCubeHomeoTopology U →
      Homeomorph.refl HilbertCube ∈ U →
      ∃ (F : Finset V) (ε : ℝ), 0 < ε ∧
        ∀ h, (∀ v ∈ F, ‖π h v - v‖ < ε) → h ∈ U

/-- Continuous injective reflexive representation of every abelian topological group
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.7
(Ferri--Galindo), p. 457; Type A (ZFC)]. Does every Hausdorff abelian topological group admit a
strongly continuous injective linear isometric representation on a reflexive Banach space? -/
def FerriGalindoAbelianGroupInjectiveReflexiveRep : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    ∃ (V : Type) (_ : NormedAddCommGroup V) (_ : NormedSpace ℝ V) (π : G → V → V),
      IsReflexiveBanach V ∧ IsStronglyContIsoRep G V π ∧ Injective π

/-- Reflexive representability of free topological groups on compact Hausdorff spaces
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.9(1) (compact
case), p. 458; Type A (ZFC)]. For every compact Hausdorff space `X`, is the Markov free
topological group `F(X)` reflexively representable? -/
def GlasnerMegrelishviliFreeTopGroupCompactReflexiveRep : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G],
    CompactSpace X → T2Space X → IsFreeTopGroupOf X G → IsReflexivelyRepresentable G

/-- Reflexive representability of free topological groups on Tychonoff spaces
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.9(1)
(Tychonoff case), p. 458; Type A (ZFC)]. For every Tychonoff space `X`, is the Markov free
topological group `F(X)` reflexively representable? -/
def GlasnerMegrelishviliFreeTopGroupTychonoffReflexiveRep : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G],
    T35Space X → IsFreeTopGroupOf X G → IsReflexivelyRepresentable G

/-- Hilbert representability of free topological groups on compact Hausdorff spaces
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.9(2) (Pestov,
compact case), p. 458; Type A (ZFC)]. For every compact Hausdorff space `X`, is the Markov free
topological group `F(X)` Hilbert representable? -/
def PestovFreeTopGroupCompactHilbertRep : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G],
    CompactSpace X → T2Space X → IsFreeTopGroupOf X G → IsHilbertRepresentable G

/-- Hilbert representability of free topological groups on Tychonoff spaces
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.9(2) (Pestov,
Tychonoff case), p. 458; Type A (ZFC)]. For every Tychonoff space `X`, is the Markov free
topological group `F(X)` Hilbert representable? -/
def PestovFreeTopGroupTychonoffHilbertRep : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G],
    T35Space X → IsFreeTopGroupOf X G → IsHilbertRepresentable G

/-- Kechris's unitary-quotient problem for Polish topological groups
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.10 (Kechris),
p. 458; Type A (ZFC)]. Is every Polish topological group a topological quotient of a subgroup of
the unitary group `U(ℓ₂)` of a separable complex Hilbert space with the strong operator
topology? -/
def KechrisPolishGroupQuotientOfUnitarySubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → PolishSpace G →
    ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H)
      (G' : Type) (_ : Group G') (_ : TopologicalSpace G')
      (π : G' → H → H) (φ : G' →* G),
      CompleteSpace H ∧ SeparableSpace H ∧ IsTopologicalGroup G' ∧
      (∀ g, (∀ x y : H, π g (x + y) = π g x + π g y) ∧
        (∀ (c : ℂ) (x : H), π g (c • x) = c • π g x) ∧
        (∀ x : H, ‖π g x‖ = ‖x‖) ∧ Bijective (π g)) ∧
      (∀ x : H, π 1 x = x) ∧ (∀ g₁ g₂ x, π (g₁ * g₂) x = π g₁ (π g₂ x)) ∧
      (∀ x : H, Continuous (fun g : G' => π g x)) ∧ Injective π ∧
      (∀ U : Set G', IsOpen U → (1 : G') ∈ U →
        ∃ (F : Finset H) (ε : ℝ), 0 < ε ∧ ∀ g : G', (∀ v ∈ F, ‖π g v - v‖ < ε) → g ∈ U) ∧
      Continuous φ ∧ IsOpenMap φ ∧ Surjective φ

/-- Reflexive triviality of the homeomorphism group of the Hilbert cube
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.11, p. 459;
Type A (ZFC)]. Is every strongly continuous isometric representation of `Homeo([0, 1]^ℕ)` on a
reflexive Banach space trivial? -/
def GlasnerMegrelishviliHomeoHilbertCubeReflexivelyTrivial : Prop :=
  ∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V]
    (π : (HilbertCube ≃ₜ HilbertCube) → V → V),
    IsReflexiveBanach V →
    (∀ h, IsLinearIsometry (π h)) →
    (∀ x, π (Homeomorph.refl HilbertCube) x = x) →
    (∀ h₁ h₂ x, π (h₁.trans h₂) x = π h₂ (π h₁ x)) →
    (∀ x : V, @Continuous (HilbertCube ≃ₜ HilbertCube) V hilbertCubeHomeoTopology _
      (fun h => π h x)) →
    ∀ h x, π h x = x

/-- Topological simplicity of the homeomorphism group of the Hilbert cube
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.11 (sufficient
criterion), p. 459; Type A (ZFC)]. Is `Homeo([0, 1]^ℕ)` topologically simple (every nontrivial
closed normal subgroup equals the entire group)? -/
def GlasnerMegrelishviliHomeoHilbertCubeTopologicallySimple : Prop :=
  ∀ N : Set (HilbertCube ≃ₜ HilbertCube),
    @IsClosed (HilbertCube ≃ₜ HilbertCube) hilbertCubeHomeoTopology N →
    Homeomorph.refl HilbertCube ∈ N →
    (∀ h₁ ∈ N, ∀ h₂ ∈ N, h₁.trans h₂ ∈ N) →
    (∀ h ∈ N, h.symm ∈ N) →
    (∀ g : HilbertCube ≃ₜ HilbertCube, ∀ h ∈ N, (g.symm.trans h).trans g ∈ N) →
    (∃ h ∈ N, h ≠ Homeomorph.refl HilbertCube) → N = univ

/-- Separating Asplund representability from reflexive representability for Polish groups
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.12, p. 459;
Type A (ZFC)]. Does there exist a Polish topological group that is Asplund representable yet not
reflexively representable? -/
def GlasnerMegrelishviliPolishGroupAsplundNotReflexiveRep : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ PolishSpace G ∧
    IsAsplundRepresentable G ∧ ¬ IsReflexivelyRepresentable G

/-- Reflexively trivial Polish group whose discretization has a nontrivial reflexive representation
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.13 (reflexive
case), p. 459; Type A (ZFC)]. Does there exist a Polish topological group whose strongly
continuous representations on reflexive Banach spaces are all trivial, yet as a discrete group
it admits a nontrivial linear isometric representation on a separable reflexive Banach space? -/
def GlasnerMegrelishviliReflexivelyTrivialPolishDiscreteNontrivial : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ PolishSpace G ∧
    (∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] (π : G → V → V),
      IsReflexiveBanach V → IsStronglyContIsoRep G V π → ∀ g x, π g x = x) ∧
    ∃ (W : Type) (_ : NormedAddCommGroup W) (_ : NormedSpace ℝ W) (ρ : G → W → W),
      IsReflexiveBanach W ∧ SeparableSpace W ∧
      (∀ g, IsLinearIsometry (ρ g)) ∧ (∀ x, ρ 1 x = x) ∧
      (∀ g h x, ρ (g * h) x = ρ g (ρ h x)) ∧ ∃ g x, ρ g x ≠ x

/-- Asplund-trivial Polish group whose discretization has a nontrivial Asplund representation
[hart-van-mill-simon-2014-recent-progress-iii, Glasner--Megrelishvili, Question 10.13 (Asplund
case), p. 459; Type A (ZFC)]. Does there exist a Polish topological group whose strongly
continuous representations on Asplund Banach spaces are all trivial, yet as a discrete group it
admits a nontrivial linear isometric representation on a separable Asplund Banach space? -/
def GlasnerMegrelishviliAsplundTrivialPolishDiscreteNontrivial : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ PolishSpace G ∧
    (∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] (π : G → V → V),
      IsAsplundBanach V → IsStronglyContIsoRep G V π → ∀ g x, π g x = x) ∧
    ∃ (W : Type) (_ : NormedAddCommGroup W) (_ : NormedSpace ℝ W) (ρ : G → W → W),
      IsAsplundBanach W ∧ SeparableSpace W ∧
      (∀ g, IsLinearIsometry (ρ g)) ∧ (∀ x, ρ 1 x = x) ∧
      (∀ g h x, ρ (g * h) x = ρ g (ρ h x)) ∧ ∃ g x, ρ g x ≠ x

/-! ## Section 2: Gruenhage — Generalized Metrizable Spaces -/

/-- Zero-set diagonal with countable extent implies submetrizability
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 2 (after Theorem 2.2, Buzyakova),
p. 474; Type A (ZFC)]. If a Tychonoff space `X` has a zero-set diagonal and countable extent,
must `X` be submetrizable? -/
def BuzyakovaZeroSetDiagonalCountableExtentSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HasZeroSetDiagonal X → topExtent X ≤ ℵ₀ → SubmetrizableSpace X

/-- Regular `G_δ`-diagonal with square of countable extent implies submetrizability
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 2 (after Theorem 2.2, Buzyakova),
p. 474; Type A (ZFC)]. If a Tychonoff space `X` has a regular `G_δ`-diagonal and `X × X` has
countable extent, must `X` be submetrizable? -/
def BuzyakovaRegularGDeltaDiagonalSquareCountableExtentSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HasRegularGDeltaDiagonal X → topExtent (X × X) ≤ ℵ₀ → SubmetrizableSpace X

/-- Regular `G_δ`-diagonal with countable extent implies submetrizability
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 2 (after Theorem 2.2, Buzyakova),
p. 474; Type A (ZFC)]. If a Tychonoff space `X` has a regular `G_δ`-diagonal and countable
extent, must `X` be submetrizable? -/
def BuzyakovaRegularGDeltaDiagonalCountableExtentSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HasRegularGDeltaDiagonal X → topExtent X ≤ ℵ₀ → SubmetrizableSpace X

/-- ZFC pseudocompact non-compact Tychonoff space of countable extent with a `G_δ`-diagonal
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 2.4(1) (Buzyakova), p. 475;
Type A (ZFC)]. Does there exist in ZFC a pseudocompact non-compact Tychonoff space with
countable extent and a `G_δ`-diagonal? -/
def BuzyakovaZfcPseudocompactNoncompactCountableExtentGDeltaDiagonal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ PseudocompactSpace X ∧ ¬ CompactSpace X ∧
    topExtent X ≤ ℵ₀ ∧ HasGDeltaDiagonal X

/-- Countably paracompact Tychonoff space with countable extent and `G_δ`-diagonal
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 2.4(2) (Buzyakova), p. 475;
Type A (ZFC)]. Is every countably paracompact Tychonoff space with countable extent and a
`G_δ`-diagonal necessarily submetrizable? -/
def BuzyakovaCountablyParacompactCountableExtentGDeltaDiagonalSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → CountablyParacompactSpace X → topExtent X ≤ ℵ₀ → HasGDeltaDiagonal X →
    SubmetrizableSpace X

/-- First-countable countably paracompact space with countable extent and `G_δ`-diagonal
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 2.4(2) (first-countable case,
Buzyakova), p. 475; Type A (ZFC)]. Is every first-countable countably paracompact Tychonoff
space with countable extent and a `G_δ`-diagonal submetrizable? -/
def BuzyakovaFirstCountableCountablyParacompactGDeltaDiagonalSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → FirstCountableTopology X → CountablyParacompactSpace X →
    topExtent X ≤ ℵ₀ → HasGDeltaDiagonal X → SubmetrizableSpace X

/-- Locally compact countably paracompact space with countable extent and `G_δ`-diagonal
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 2.4(2) (locally compact case,
Buzyakova), p. 475; Type A (ZFC)]. Is every locally compact countably paracompact Tychonoff
space with countable extent and a `G_δ`-diagonal submetrizable? -/
def BuzyakovaLocallyCompactCountablyParacompactGDeltaDiagonalSubmetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LocallyCompactSpace X → CountablyParacompactSpace X →
    topExtent X ≤ ℵ₀ → HasGDeltaDiagonal X → SubmetrizableSpace X

/-- Weakly continuously Urysohn spaces versus continuously Urysohn spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 4.3 (Gruenhage--Zenor),
p. 477; Type A (ZFC)]. Is every weakly continuously Urysohn (`wcU`) space continuously Urysohn
(`cU`)? -/
def GruenhageZenorWeaklyContinuouslyUrysohnIsContinuouslyUrysohn : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsWeaklyContinuouslyUrysohn X → IsContinuouslyUrysohn X

/-- Hereditary `M₁` property for `C_k(X)` of Polish spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 7 (after Theorem 7.3), p. 481;
Type A (ZFC)]. For every Polish space `X`, is the function space `C_k(X)` (with the compact-open
topology) hereditarily an `M₁`-space? -/
def GruenhageCkPolishHereditarilyM1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    PolishSpace X → ∀ S : Set C(X, ℝ), IsM1Space S

/-- `C_k(X)` of every Polish space is a `μ`-space
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 7 (after Theorem 7.3), p. 481;
Type A (ZFC)]. For every Polish space `X`, is the function space `C_k(X)` (with the compact-open
topology) a `μ`-space? -/
def GruenhageCkPolishIsMuSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    PolishSpace X → IsMuSpace C(X, ℝ)

/-- Every regular `m₂`-space (weakly Japanese) is an `m₁`-space (Japanese)
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 8.1(1) (Buck;
Dow--Martínez--Tkachuk), p. 481; Type A (ZFC)]. Must every regular `T₁` space in which each point
has a closure-preserving local quasi-base have a closure-preserving open local base at each
point? -/
def BuckRegularLocalM2IsLocalM1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsLocalM2Space X → IsLocalM1Space X

/-- Every compact Hausdorff `m₂`-space is an `m₁`-space
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 8 (after Question 8.1,
Dow--Martínez--Tkachuk), p. 481; Type A (ZFC)]. Must every compact Hausdorff weakly Japanese
(`m₂`) space be Japanese (`m₁`)? -/
def DowMartinezTkachukCompactLocalM2IsLocalM1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsLocalM2Space X → IsLocalM1Space X

/-- Hereditariness of the `m₁` (Japanese) property
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 8.1(2) (hereditary part,
Buck), p. 481; Type A (ZFC)]. Is every subspace of a regular `T₁` `m₁`-space again an
`m₁`-space? -/
def BuckLocalM1Hereditary : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsLocalM1Space X → ∀ S : Set X, IsLocalM1Space S

/-- Closed hereditariness of the `m₁` (Japanese) property
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 8.1(2) (closed hereditary
part, Buck), p. 481; Type A (ZFC)]. Is every closed subspace of a regular `T₁` `m₁`-space again
an `m₁`-space? -/
def BuckLocalM1ClosedHereditary : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsLocalM1Space X →
    ∀ F : Set X, IsClosed F → IsLocalM1Space F

/-- Every Hausdorff `m₃`-space (monotonically Hausdorff) is an `m₂`-space
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 8 (Buck), p. 481; Type A (ZFC)].
Does `m₃` imply `m₂` in the class of regular Hausdorff spaces? -/
def BuckLocalM3ImpliesLocalM2 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T2Space X → IsLocalM3Space X → IsLocalM2Space X

/-- Every monotonically normal space is an `m₁`-space (Japanese)
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 8 (Dow--Martínez--Tkachuk),
p. 481; Type A (ZFC)]. Must every monotonically normal space have a closure-preserving open
local base at every point? -/
def DowMartinezTkachukMonotonicallyNormalIsLocalM1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMonotonicallyNormal X → IsLocalM1Space X

/-- Is `C_p([0, 1])` a `μ`-space?
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 11 (after Theorem 11.2,
Tamano--Todorčević), p. 484; Type A (ZFC)]. Is the pointwise function space `C_p([0, 1], ℝ)` a
`μ`-space? -/
def TamanoTodorcevicCpUnitIntervalIsMuSpace : Prop :=
  IsMuSpace (CpSpace (Set.Icc (0 : ℝ) 1))

/-- Almost `𝔠`-resolvability of crowded monotonically normal spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 14 (Juhász--Soukup--Szentmiklóssy),
p. 487; Type A (ZFC)]. Is every crowded monotonically normal space almost `𝔠`-resolvable? -/
def JuhaszSoukupSzentmiklossyMonotonicallyNormalAlmostContinuumResolvable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMonotonicallyNormal X → IsCrowdedSpace X → IsAlmostKappaResolvable X ℝ

/-- Monotonically monolithic spaces with caliber `ℵ₁` are cosmic
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 15 (after Theorem 15.5, Tkachuk),
p. 490; Type A (ZFC)]. Is every regular `T₁` monotonically monolithic space having caliber `ℵ₁`
necessarily cosmic? -/
def TkachukMonotonicallyMonolithicCaliberAlephOneCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsMonotonicallyMonolithic X → HasCaliber X OmegaOne →
    IsCosmicSpace X

/-- Noetherian type dropping to `ℵ₀` under squaring
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 19 (Balogh--Bennett et al.),
p. 494; Type A (ZFC)]. Does there exist a regular `T₁` space `X` whose Noetherian type satisfies
`Nt(X²) = ℵ₀ < Nt(X)`? -/
def BaloghBennettNoetherianTypeDropsInSquare : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ noetherianType (X × X) = ℵ₀ ∧ ℵ₀ < noetherianType X

/-- Compact Hausdorff spaces whose product has Noetherian type strictly below both factors
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 19 (Kojman--Milovich--Spadaro),
p. 494; Type A (ZFC)]. Do there exist compact Hausdorff spaces `X` and `Y` such that
`ℵ₀ = Nt(X × Y) < min(Nt(X), Nt(Y))`? -/
def KojmanMilovichSpadaroCompactNoetherianTypeDropsInProduct : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    CompactSpace X ∧ T2Space X ∧ CompactSpace Y ∧ T2Space Y ∧
    noetherianType (X × Y) = ℵ₀ ∧ ℵ₀ < noetherianType X ∧ ℵ₀ < noetherianType Y

/-- Regular spaces below the first strongly inaccessible cardinal have a van Douwen Noetherian base
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 19 (van Douwen / Szentmiklóssy),
p. 494; Type A (ZFC)]. Does every regular `T₁` space whose cardinality is smaller than every
strongly inaccessible cardinal admit a base with no infinite strictly increasing chain? -/
def VanDouwenSzentmiklossyRegularBelowInaccessibleNoetherianBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X →
    (∀ κ : Cardinal.{0}, IsStronglyInaccessible κ → #X < κ) →
    HasVanDouwenNoetherianBase X

/-- ZFC crowded Baire space with a `G_δ`-diagonal and discrete covering number below `𝔠`
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Sec. 22 (after Theorem 22.3, Bella),
p. 496; Type A (ZFC)]. Does there exist in ZFC a crowded regular Baire space with a
`G_δ`-diagonal satisfying `dis(X) < 𝔠`? -/
def BellaZfcBaireGDeltaDiagonalDiscreteCoverLtContinuum : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ BaireSpace X ∧ IsCrowdedSpace X ∧
    HasGDeltaDiagonal X ∧ discreteCoverNum X < Cardinal.continuum.{0}

/-- Discrete covering number bounds dispersion character for compact Hausdorff spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 22.5
(Juhász--Szentmiklóssy), p. 496; Type A (ZFC)]. Does every compact Hausdorff space `X` satisfy
`dis(X) ≥ Δ(X)`? -/
def JuhaszSzentmiklossyCompactDiscreteCoverGeDispersionChar : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → dispersionChar X ≤ discreteCoverNum X

/-- Preservation of metrizability number under perfect surjections
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 22.7 (general case), p. 496;
Type A (ZFC)]. For every infinite cardinal `κ`, if a regular `T₁` space `X` is a union of
`κ`-many metrizable subspaces and `f : X → Y` is a perfect surjection onto a regular `T₁` space
`Y`, must `Y` also be a union of `κ`-many metrizable subspaces? -/
def GruenhageMetrizabilityNumPreservedByPerfectMaps : Prop :=
  ∀ (κ : Cardinal.{0}) (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    ℵ₀ ≤ κ → RegularSpace X → T1Space X → RegularSpace Y → T1Space Y →
    IsPerfectMap f → metrizabilityNum X ≤ κ → metrizabilityNum Y ≤ κ

/-- Szymański's problem on continuous images of compact countable unions of metrizable subspaces
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 22.7 (compact `κ = ℵ₀` case,
Szymański), p. 496; Type A (ZFC)]. If a compact Hausdorff space `X` is a countable union of
metrizable subspaces, must every continuous Hausdorff image of `X` also be a countable union of
metrizable subspaces? -/
def SzymanskiCompactCountableUnionMetrizableContinuousImage : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    CompactSpace X → T2Space X → T2Space Y → Continuous f → Surjective f →
    metrizabilityNum X ≤ ℵ₀ → metrizabilityNum Y ≤ ℵ₀

/-- Hereditarily meta-Lindelöf compactum with countable metrizability number not Corson compact
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 22.9 (Corson case,
Juhász--Szentmiklóssy--Szymański), p. 497; Type A (ZFC)]. Does there exist a hereditarily
meta-Lindelöf compact Hausdorff space `X` with `m(X) = ℵ₀` that is not Corson compact? -/
def JuhaszSzentmiklossySzymanskiHMetaLindelofCountableMetrizNotCorson : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ (∀ S : Set X, IsMetaLindelof S) ∧
    metrizabilityNum X = ℵ₀ ∧ ¬ CorsonCompactSpace X

/-- Hereditarily `σ`-metacompact compactum with countable metrizability number not Eberlein compact
[hart-van-mill-simon-2014-recent-progress-iii, Gruenhage, Question 22.9 (Eberlein case,
Juhász--Szentmiklóssy--Szymański), p. 497; Type A (ZFC)]. Does there exist a hereditarily
`σ`-metacompact compact Hausdorff space `X` with `m(X) = ℵ₀` that is not Eberlein compact? -/
def JuhaszSzentmiklossySzymanskiHSigmaMetacompactCountableMetrizNotEberlein : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ (∀ S : Set X, IsSigmaMetacompact S) ∧
    metrizabilityNum X = ℵ₀ ∧ ¬ EberleinCompactSpace X

/-! ## Section 3: Gutev — Selections and Hyperspaces -/

/-- Normal spaces with a continuous weak selection are weakly orderable
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Sec. 1 (Gutev--Nogura [51, Question 5]),
p. 537; Type A (ZFC)]. Is every normal Hausdorff space that admits a continuous weak selection
necessarily weakly orderable? -/
def GutevNoguraNormalWeakSelectionWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    NormalSpace X → T2Space X → HasWeakSelection X → IsWeaklyOrderable X

/-- Spaces with a continuous Vietoris selection are Sorgenfrey well-ordered
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 2.18 (Gutev--Nogura [47, Q388]),
p. 545; Type A (ZFC)]. Must every Hausdorff space admitting a continuous selection for `ℱ(X)`
be Sorgenfrey well-ordered? -/
def GutevNoguraVietorisSelectionImpliesSorgenfreyWellOrdered : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → HasVietorisSelection X → IsSorgenfreyWellOrdered X

/-- Countably compact Hausdorff spaces with a continuous weak selection are weakly orderable
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 3.10 (Hausdorff case, Artico et
al. [9]), p. 547; Type A (ZFC)]. Is every countably compact Hausdorff space admitting a
continuous weak selection weakly orderable? -/
def ArticoCountablyCompactHausdorffWeakSelectionWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → CountablyCompactSpace X → HasWeakSelection X → IsWeaklyOrderable X

/-- Regular countably compact spaces with a continuous weak selection are weakly orderable
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 3.10 (regular case, Artico et
al. [9]), p. 547; Type A (ZFC)]. Is every regular `T₁` countably compact space admitting a
continuous weak selection weakly orderable? -/
def ArticoCountablyCompactRegularWeakSelectionWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → CountablyCompactSpace X → HasWeakSelection X →
    IsWeaklyOrderable X

/-- Pseudocompact spaces with a continuous Vietoris selection are topologically well-subordered
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 3.13, p. 548; Type A (ZFC)]. Must
every pseudocompact Tychonoff space admitting a continuous selection for `ℱ(X)` be topologically
well-subordered? -/
def GutevPseudocompactVietorisSelectionWellSubordered : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → PseudocompactSpace X → HasVietorisSelection X →
    IsTopologicallyWellSubordered X

/-- Sequentially compact spaces with a continuous Vietoris selection are Sorgenfrey well-ordered
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 3.15 (Gutev--Nogura [47, Q389]),
p. 548; Type A (ZFC)]. Must every sequentially compact Hausdorff space admitting a continuous
selection for `ℱ(X)` be Sorgenfrey well-ordered? -/
def GutevNoguraSeqCompactVietorisSelectionSorgenfreyWellOrdered : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → SeqCompactSpace X → HasVietorisSelection X → IsSorgenfreyWellOrdered X

/-- Tychonoff spaces with a continuous zero-selection inject continuously into an ordinal space
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 3.20 (Tychonoff case, Artico et
al. [2, 3]), p. 550; Type A (ZFC)]. Does every Tychonoff space with a continuous zero-selection
for `ℱ(X)` admit a continuous injection into an ordinal space? -/
def ArticoTychonoffZeroSelectionInjectsOrdinal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HasZeroSelection X →
    ∃ (L : Type) (tL : TopologicalSpace L) (f : X → L),
      @IsOrdinalSpace L tL ∧ @Continuous X L _ tL f ∧ Injective f

/-- Hausdorff spaces with a continuous zero-selection inject continuously into an ordinal space
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 3.20 (Hausdorff case, Artico et
al. [2, 3]), p. 550; Type A (ZFC)]. Does every Hausdorff space with a continuous zero-selection
for `ℱ(X)` admit a continuous injection into an ordinal space? -/
def ArticoHausdorffZeroSelectionInjectsOrdinal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → HasZeroSelection X →
    ∃ (L : Type) (tL : TopologicalSpace L) (f : X → L),
      @IsOrdinalSpace L tL ∧ @Continuous X L _ tL f ∧ Injective f

/-- Compact spaces with a Vietoris u.s.c. zero multi-selection are ordinal spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 3.22 (Gutev [37, Q1]), p. 551;
Type A (ZFC)]. Must every compact Hausdorff space admitting a Vietoris u.s.c. zero
multi-selection for `ℱ(X)` be homeomorphic to an ordinal space? -/
def GutevCompactUscZeroMultiSelectionOrdinal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∃ Φ : VietorisHyperspace X → VietorisHyperspace X, IsUscMulti Φ ∧
      ∀ F : VietorisHyperspace X, (Φ F).val ⊆ F.val ∧
        ∀ x ∈ (Φ F).val, ∃ U : Set X, IsOpen U ∧ F.val ∩ U = {x}) →
    IsOrdinalSpace X

/-- Compact spaces with a Vietoris continuous zero multi-selection are ordinal spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 3.23 (Gutev [37, Q2]), p. 551;
Type A (ZFC)]. Must every compact Hausdorff space admitting a Vietoris continuous zero
multi-selection for `ℱ(X)` be homeomorphic to an ordinal space? -/
def GutevCompactContZeroMultiSelectionOrdinal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∃ Φ : VietorisHyperspace X → VietorisHyperspace X, IsUscMulti Φ ∧ IsLscMulti Φ ∧
      ∀ F : VietorisHyperspace X, (Φ F).val ⊆ F.val ∧
        ∀ x ∈ (Φ F).val, ∃ U : Set X, IsOpen U ∧ F.val ∩ U = {x}) →
    IsOrdinalSpace X

/-- Weak selection without a continuous selection on `ℱ_n(X)` for some `n > 2`
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.2 (general `n > 2`,
Gutev--Nogura [44, 47]), p. 553; Type A (ZFC)]. Does there exist a Hausdorff space `X` admitting
a continuous weak selection whose symmetric product `ℱ_n(X)` admits no continuous selection for
some `n > 2`? -/
def GutevNoguraWeakSelectionNoSymProdSelection : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    T2Space X ∧ 2 < n ∧ HasWeakSelection X ∧ ¬ HasSymProdSelection X n

/-- Weak selection without a continuous selection on `ℱ₃(X)`
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.2 (`n = 3` case, Gutev--Nogura),
p. 560; Type A (ZFC)]. Does there exist a Hausdorff space `X` admitting a continuous weak
selection whose third symmetric product `ℱ₃(X)` admits no continuous selection? -/
def GutevNoguraWeakSelectionNoF3Selection : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ HasWeakSelection X ∧ ¬ HasSymProdSelection X 3

/-- Countable approachability of selected sequence limits in spaces with a clopen `π`-base
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.15, p. 557; Type A (ZFC)]. Let
`X` be a Hausdorff space with a clopen `π`-base and `p : X` the limit of a sequence in `X \ {p}`
such that `p = f(X)` for some continuous Vietoris selection `f`. Must `p` be countably
approachable? -/
def GutevClopenPiBaseSelectedLimitCountablyApproachable : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (p : X) (x : ℕ → X),
    T2Space X →
    (∃ P : Set (Set X), (∀ U ∈ P, IsClopen U ∧ U.Nonempty) ∧
      ∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) →
    (∀ n, x n ≠ p) → Tendsto x atTop (𝓝 p) →
    (∃ f : VietorisHyperspace X → X, Continuous f ∧ (∀ F, f F ∈ F.val) ∧
      ∀ h : IsClosed (univ : Set X) ∧ (univ : Set X).Nonempty, f ⟨univ, h⟩ = p) →
    ∃ g : VietorisHyperspace X → X, Continuous g ∧ (∀ F, g F ∈ F.val) ∧
      ∀ F : VietorisHyperspace X, range x ⊆ F.val → g F = p

/-- Continuous at-most-2-to-1 map into a LOTS from every space with a continuous weak selection
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.27 (Hrušák--Martínez-Ruiz [58]),
p. 560; Type A (ZFC)]. Does every Hausdorff space admitting a continuous weak selection admit a
continuous map into a LOTS whose point preimages all have cardinality at most 2? -/
def HrusakMartinezRuizWeakSelectionTwoToOneIntoLots : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → HasWeakSelection X →
    ∃ (L : Type) (tL : TopologicalSpace L) (f : X → L),
      @IsLots L tL ∧ @Continuous X L _ tL f ∧ ∀ y : L, #((f ⁻¹' {y} : Set X)) ≤ 2

/-- Continuous weak selection implies a continuous selection on `𝒞(X)`
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.28 (general case,
Hrušák--Martínez-Ruiz [58]), p. 560; Type A (ZFC)]. Does every Hausdorff space admitting a
continuous weak selection admit a continuous Vietoris selection on its compact subsets `𝒞(X)`? -/
def HrusakMartinezRuizWeakSelectionImpliesCompactSelection : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → HasWeakSelection X → HasCompactSelection X

/-- Continuous weak selection on separable spaces implies a continuous selection on `𝒞(X)`
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.28 (separable case,
Hrušák--Martínez-Ruiz [58]), p. 560; Type A (ZFC)]. Does every separable Hausdorff space
admitting a continuous weak selection admit a continuous selection on `𝒞(X)`? -/
def HrusakMartinezRuizSeparableWeakSelectionImpliesCompactSelection : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → SeparableSpace X → HasWeakSelection X → HasCompactSelection X

/-- Second-countable space with an `[X]^n` selection (`n ≥ 3`) but no continuous weak selection
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.29 (Hrušák--Martínez-Ruiz [58]),
p. 560; Type A (ZFC)]. Does there exist a second-countable Hausdorff space admitting a continuous
selection on `[X]^n` for some `n ≥ 3`, yet admitting no continuous weak selection? -/
def HrusakMartinezRuizSecondCountableExactNSelectionNoWeakSelection : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    T2Space X ∧ SecondCountableTopology X ∧ 3 ≤ n ∧
    HasExactNSelection X n ∧ ¬ HasWeakSelection X

/-- Properly continuous weak selection implies weak orderability
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.31 (general case,
Gutev--Nogura [51, Q3]), p. 561; Type A (ZFC)]. Is every Hausdorff space admitting a properly
continuous weak selection weakly orderable? -/
def GutevNoguraProperlyContWeakSelectionWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → HasProperlyContWeakSelection X → IsWeaklyOrderable X

/-- Properly continuous weak selection on separable first-countable locally compact spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.31 (separable first-countable
locally compact case, Gutev--Nogura [51, Q3]), p. 561; Type A (ZFC)]. Is every separable,
first-countable, locally compact Hausdorff space with a properly continuous weak selection
weakly orderable? -/
def GutevNoguraSepFirstCountLocallyCompactProperlyContWeakOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → SeparableSpace X → FirstCountableTopology X → LocallyCompactSpace X →
    HasProperlyContWeakSelection X → IsWeaklyOrderable X

/-- Compact spaces with a separately continuous weak selection are weakly orderable
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.33 (compact case, Artico et
al. [9]), p. 562; Type A (ZFC)]. Is every compact Hausdorff space admitting a separately
continuous weak selection weakly orderable (equivalently orderable)? -/
def ArticoCompactSeparatelyContWeakSelectionWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → HasSeparatelyContWeakSelection X → IsWeaklyOrderable X

/-- Countably compact spaces with a separately continuous weak selection are weakly orderable
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.33 (countably compact case,
Artico et al. [9]), p. 562; Type A (ZFC)]. Is every countably compact Hausdorff space admitting
a separately continuous weak selection weakly orderable? -/
def ArticoCountablyCompactSeparatelyContWeakSelectionWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → CountablyCompactSpace X → HasSeparatelyContWeakSelection X →
    IsWeaklyOrderable X

/-- Every `wDS` space is weakly orderable
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Sec. 4 (Hrušák--Martínez-Ruiz [59] /
Nogura), p. 563; Type A (ZFC)]. Is every space weakly determined by selections (`wDS`) weakly
orderable? -/
def HrusakMartinezRuizWdsImpliesWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsWdsSpace X → IsWeaklyOrderable X

/-- Every normal `wDS` space is a `DS` space
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Sec. 4 (Hrušák--Martínez-Ruiz [59] /
Nogura), p. 563; Type A (ZFC)]. Must every normal `wDS` space be determined by a continuous
weak selection (`DS`)? -/
def HrusakMartinezRuizNormalWdsImpliesDs : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    NormalSpace X → IsWdsSpace X → IsDsSpace X

/-- Existence of a `CWS`-space with exact finite `cws`-number `n > 2`
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.36 (finite `n > 2` case,
García-Ferreira et al. [26, Q2.11]), p. 564; Type A (ZFC)]. Does there exist a `CWS`-space `X`
with `cws(X) = n` for some finite integer `n > 2`? -/
def GarciaFerreiraCwsNumberFiniteGtTwo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (n : ℕ),
    2 < n ∧ IsCwsSpaceWithCardLe X (n : Cardinal.{0}) ∧
    ¬ IsCwsSpaceWithCardLe X ((n - 1 : ℕ) : Cardinal.{0})

/-- Existence of a `CWS`-space with `cws(X) = ℵ₀`
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.36 (`ℵ₀` case, García-Ferreira
et al. [26, Q2.11]), p. 564; Type A (ZFC)]. Does there exist a `CWS`-space `X` with
`cws(X) = ℵ₀` (not representable by any finite family of continuous weak selections)? -/
def GarciaFerreiraCwsNumberCountablyInfinite : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsCwsSpaceWithCardLe X ℵ₀ ∧ ∀ n : ℕ, ¬ IsCwsSpaceWithCardLe X (n : Cardinal.{0})

/-- Weak selection with Lindelöf square implies weak orderability
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.45 (Gutev [35, Q2];
Gutev--Nogura [51, Q6]), p. 566; Type A (ZFC)]. Is every Hausdorff space `X` admitting a
continuous weak selection whose square `X × X` is Lindelöf necessarily weakly orderable? -/
def GutevWeakSelectionLindelofSquareWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → HasWeakSelection X → LindelofSpace (X × X) → IsWeaklyOrderable X

/-- Separable collectionwise Hausdorff spaces with a weak selection are weakly orderable
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.47 (Gutev [35, Q3];
Gutev--Nogura [51, Q7]), p. 567; Type A (ZFC)]. Is every separable collectionwise Hausdorff
space admitting a continuous weak selection necessarily weakly orderable? -/
def GutevSeparableCwhWeakSelectionWeaklyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → SeparableSpace X → IsCollectionwiseHausdorff X → HasWeakSelection X →
    IsWeaklyOrderable X

/-- Separable spaces with countably many `≤_f`-jumps are weakly orderable keeping jumps convex
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 4.48 (Gutev--Nogura [51, Q8]),
p. 567; Type A (ZFC)]. Let `X` be a separable Hausdorff space with a continuous weak selection
`f` having countably many `≤_f`-jumps. Must `X` be weakly orderable by a linear order in which
every `≤_f`-jump is convex (adjacent)? -/
def GutevNoguraCountableJumpsConvexWeakOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (f : X × X → X),
    T2Space X → SeparableSpace X → IsWeakSelectionMap f → Continuous f →
    let isJump (x y : X) : Prop :=
      x ≠ y ∧ f (x, y) = x ∧
      ∀ z : X, z ≠ x → z ≠ y →
        ¬ (f (x, z) = x ∧ f (z, y) = z) ∧ ¬ (f (y, z) = y ∧ f (z, x) = z)
    {p : X × X | isJump p.1 p.2}.Countable →
    ∃ o : LinearOrder X,
      (∀ a : X, IsOpen {y : X | o.lt y a} ∧ IsOpen {y : X | o.lt a y}) ∧
      ∀ x y : X, isJump x y → ∀ z : X, ¬ (o.lt x z ∧ o.lt z y) ∧ ¬ (o.lt y z ∧ o.lt z x)

/-- Proximal selection on completely metrizable totally `d`-disconnected spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 5.15 (general case,
Costantini--Gutev [13, Q1]), p. 572; Type A (ZFC)]. Let `(X, d)` be a completely metrizable
space that is totally `d`-disconnected. Does `ℱ(X)` admit a `τ_{Δ(d)}`-continuous selection? -/
def CostantiniGutevCompleteMetricTotallyDDisconnectedProximalSelection : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsCompletelyMetrizableSpace X → IsTotallyDDisconnected X →
    ∃ s : VietorisHyperspace X → X,
      @Continuous (VietorisHyperspace X) X (proximalHyperTopology X) _ s ∧
      ∀ F : VietorisHyperspace X, s F ∈ F.val

/-- Proximal selection on strongly zero-dimensional completely metrizable totally `d`-disconnected
spaces [hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 5.15 (strongly
zero-dimensional case, Costantini--Gutev [13, Q1]), p. 572; Type A (ZFC)]. Let `(X, d)` be a
strongly zero-dimensional completely metrizable space that is totally `d`-disconnected. Does
`ℱ(X)` admit a `τ_{Δ(d)}`-continuous selection? -/
def CostantiniGutevStronglyZdCompleteMetricTotallyDDisconnectedProximal : Prop :=
  ∀ (X : Type) [MetricSpace X],
    StronglyZeroDimensional X → IsCompletelyMetrizableSpace X → IsTotallyDDisconnected X →
    ∃ s : VietorisHyperspace X → X,
      @Continuous (VietorisHyperspace X) X (proximalHyperTopology X) _ s ∧
      ∀ F : VietorisHyperspace X, s F ∈ F.val

/-- Proximal selection on metrizable scattered totally `d`-disconnected spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 5.16 (Costantini--Gutev [13, Q2]),
p. 573; Type A (ZFC)]. Let `(X, d)` be a metrizable scattered space that is totally
`d`-disconnected. Does `ℱ(X)` admit a `τ_{Δ(d)}`-continuous selection? -/
def CostantiniGutevScatteredMetricTotallyDDisconnectedProximalSelection : Prop :=
  ∀ (X : Type) [MetricSpace X],
    ScatteredSpace X → IsTotallyDDisconnected X →
    ∃ s : VietorisHyperspace X → X,
      @Continuous (VietorisHyperspace X) X (proximalHyperTopology X) _ s ∧
      ∀ F : VietorisHyperspace X, s F ∈ F.val

/-- Ball-topology selection on every zero-dimensional Polish metric space
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 5.28, p. 575; Type A (ZFC)]. For
every zero-dimensional Polish space `X` and compatible metric `d`, does `ℱ(X)` admit a
`τ_{B(d)}`-continuous selection? -/
def GutevZeroDimPolishEveryMetricBallSelection : Prop :=
  ∀ (X : Type) [MetricSpace X],
    ZeroDimensionalSpace X → PolishSpace X →
    ∃ s : VietorisHyperspace X → X,
      @Continuous (VietorisHyperspace X) X (ballHyperTopology X) _ s ∧
      ∀ F : VietorisHyperspace X, s F ∈ F.val

/-- Metric dependence of Ball-topology selections on strongly zero-dimensional metrizable spaces
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 5.30 (Gutev [40, Q2]), p. 576;
Type A (ZFC)]. Does there exist a strongly zero-dimensional metrizable space admitting two
compatible metrics `d, ρ` such that `ℱ(X)` has a `τ_{B(d)}`-continuous selection but no
`τ_{B(ρ)}`-continuous selection? -/
def GutevBallSelectionDependsOnCompatibleMetric : Prop :=
  ∃ (X₁ X₂ : Type) (_ : MetricSpace X₁) (_ : MetricSpace X₂),
    StronglyZeroDimensional X₁ ∧ Nonempty (X₁ ≃ₜ X₂) ∧
    (∃ s : VietorisHyperspace X₁ → X₁,
      @Continuous (VietorisHyperspace X₁) X₁ (ballHyperTopology X₁) _ s ∧
      ∀ F : VietorisHyperspace X₁, s F ∈ F.val) ∧
    ¬ ∃ s : VietorisHyperspace X₂ → X₂,
      @Continuous (VietorisHyperspace X₂) X₂ (ballHyperTopology X₂) _ s ∧
      ∀ F : VietorisHyperspace X₂, s F ∈ F.val

/-- Non-separable strongly zero-dimensional metric space with a Wijsman-continuous selection
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 5.31 (Wijsman case, Gutev
[40, Q1]), p. 576; Type A (ZFC)]. Does there exist a strongly zero-dimensional non-separable
metric space `(X, d)` such that `ℱ(X)` admits a `τ_{W(d)}`-continuous selection? -/
def GutevNonseparableMetricWijsmanSelection : Prop :=
  ∃ (X : Type) (_ : MetricSpace X),
    StronglyZeroDimensional X ∧ ¬ SeparableSpace X ∧
    ∃ s : VietorisHyperspace X → X,
      @Continuous (VietorisHyperspace X) X (wijsmanHyperTopology X) _ s ∧
      ∀ F : VietorisHyperspace X, s F ∈ F.val

/-- Non-separable strongly zero-dimensional metric space with a Ball-proximal continuous selection
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 5.31 (Ball-proximal case, Gutev
[40, Q1]), p. 576; Type A (ZFC)]. Does there exist a strongly zero-dimensional non-separable
metric space `(X, d)` such that `ℱ(X)` admits a `τ_{ΔB(d)}`-continuous selection? -/
def GutevNonseparableMetricBallProximalSelection : Prop :=
  ∃ (X : Type) (_ : MetricSpace X),
    StronglyZeroDimensional X ∧ ¬ SeparableSpace X ∧
    ∃ s : VietorisHyperspace X → X,
      @Continuous (VietorisHyperspace X) X (ballProximalHyperTopology X) _ s ∧
      ∀ F : VietorisHyperspace X, s F ∈ F.val

/-- Non-separable strongly zero-dimensional metric space with a Ball-continuous selection
[hart-van-mill-simon-2014-recent-progress-iii, Gutev, Problem 5.31 (Ball case, Gutev [40, Q1]),
p. 576; Type A (ZFC)]. Does there exist a strongly zero-dimensional non-separable metric space
`(X, d)` such that `ℱ(X)` admits a `τ_{B(d)}`-continuous selection? -/
def GutevNonseparableMetricBallSelection : Prop :=
  ∃ (X : Type) (_ : MetricSpace X),
    StronglyZeroDimensional X ∧ ¬ SeparableSpace X ∧
    ∃ s : VietorisHyperspace X → X,
      @Continuous (VietorisHyperspace X) X (ballHyperTopology X) _ s ∧
      ∀ F : VietorisHyperspace X, s F ∈ F.val

/-! ## Section 4: Hoehn, Oversteegen, & Tymchatyn — Continuum Theory -/

/-- Every homogeneous tree-like metric continuum has span zero
[hart-van-mill-simon-2014-recent-progress-iii, Hoehn--Oversteegen--Tymchatyn, Problem 1.6,
p. 583; Type A (ZFC)]. Does every (not necessarily planar) homogeneous tree-like metric continuum
have span zero? -/
def HoehnOversteegenTymchatynHomogeneousTreeLikeHasSpanZero : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsHomogeneousSpace X → IsTreeLikeContinuum X → HasSpanZero X

/-- Every hereditarily indecomposable metric continuum with span zero is chainable
[hart-van-mill-simon-2014-recent-progress-iii, Hoehn--Oversteegen--Tymchatyn, Problem 1.7
(general case), p. 583; Type A (ZFC)]. Must every hereditarily indecomposable metric continuum
with span zero be chainable (equivalently, homeomorphic to the pseudo-arc)? -/
def HoehnOversteegenTymchatynHereditarilyIndecomposableSpanZeroChainable : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsHereditarilyIndecomposable X → HasSpanZero X → IsChainableContinuum X

/-- Every planar hereditarily indecomposable continuum with span zero is chainable
[hart-van-mill-simon-2014-recent-progress-iii, Hoehn--Oversteegen--Tymchatyn, Problem 1.7
(planar case), p. 583; Type A (ZFC)]. Must every planar hereditarily indecomposable metric
continuum with span zero be chainable (homeomorphic to the pseudo-arc)? -/
def HoehnOversteegenTymchatynPlanarHereditarilyIndecomposableSpanZeroChainable : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsPlanarSpace X → IsHereditarilyIndecomposable X → HasSpanZero X → IsChainableContinuum X

/-- Hereditarily indecomposable non-chainable tree-like continuum whose Cantor product is planar
[hart-van-mill-simon-2014-recent-progress-iii, Hoehn--Oversteegen--Tymchatyn, Problem 1.9,
p. 584; Type A (ZFC)]. Does there exist a hereditarily indecomposable tree-like non-chainable
metric continuum `X` such that `X × {0, 1}^ℕ` embeds in the plane `ℝ²`? -/
def HoehnOversteegenTymchatynHereditarilyIndecomposableCantorProductPlanar : Prop :=
  ∃ (X : Type) (_ : MetricSpace X),
    IsHereditarilyIndecomposable X ∧ IsTreeLikeContinuum X ∧ ¬ IsChainableContinuum X ∧
    IsPlanarSpace (X × (ℕ → Bool))

/-- Tree-like non-chainable continuum with planar Cantor product must have span zero
[hart-van-mill-simon-2014-recent-progress-iii, Hoehn--Oversteegen--Tymchatyn, Problem 1.10,
p. 584; Type A (ZFC)]. If `X` is a tree-like non-chainable metric continuum such that
`X × {0, 1}^ℕ` embeds in the plane `ℝ²`, must `X` have span zero? -/
def HoehnOversteegenTymchatynPlanarCantorProductImpliesSpanZero : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsTreeLikeContinuum X → ¬ IsChainableContinuum X → IsPlanarSpace (X × (ℕ → Bool)) →
    HasSpanZero X

/-- Fixed-point property for negatively oriented degree-2 branched coverings on plane continua
[hart-van-mill-simon-2014-recent-progress-iii, Hoehn--Oversteegen--Tymchatyn, Problem 2.4,
p. 587; Type A (ZFC)]. Does every non-separating plane continuum `K ⊆ ℝ²` invariant under a
negatively oriented degree-2 branched covering of `ℝ²` with a unique branch point (topologically
modeled by `h₂ ∘ (z ↦ conj(z)²) ∘ h₁`) contain a fixed point? -/
def BlokhOversteegenNegativelyOrientedDegreeTwoBranchedCoverFpp : Prop :=
  ∀ (h₁ h₂ : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)) (K : Set (ℝ × ℝ)),
    let f : ℝ × ℝ → ℝ × ℝ := fun p =>
      let q := h₁ p
      h₂ (q.1 ^ 2 - q.2 ^ 2, -(2 * q.1 * q.2))
    IsNonseparatingPlaneContinuum K → f '' K ⊆ K → ∃ x ∈ K, f x = x

/-- Fixed-point property for composant-preserving maps of indecomposable planar tree-like continua
[hart-van-mill-simon-2014-recent-progress-iii, Hoehn--Oversteegen--Tymchatyn, Problem 2.13,
p. 588; Type A (ZFC)]. Does every indecomposable planar tree-like continuum have the fixed-point
property for continuous self-maps taking each composant onto itself? -/
def HoehnOversteegenTymchatynIndecomposablePlanarTreeLikeComposantFpp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsIndecomposableContinuum X → IsPlanarSpace X → IsTreeLikeContinuum X →
    ∀ f : X → X, Continuous f → (∀ p : X, f '' composantOf p = composantOf p) →
      ∃ x : X, f x = x

/-- Local connectedness of the Mandelbrot set (MLC Conjecture)
[hart-van-mill-simon-2014-recent-progress-iii, Hoehn--Oversteegen--Tymchatyn, Conjecture 3.9,
p. 591; Type A (ZFC)]. Is the Mandelbrot set `M₂ ⊆ ℝ²` locally connected? -/
def MandelbrotSetLocallyConnected : Prop :=
  LocallyConnectedSpace MandelbrotSet

/-- Arcwise connectedness of the Mandelbrot set
[hart-van-mill-simon-2014-recent-progress-iii, Hoehn--Oversteegen--Tymchatyn, Problem 3.10,
p. 591; Type A (ZFC)]. Is the Mandelbrot set `M₂ ⊆ ℝ²` arcwise connected? -/
def MandelbrotSetArcwiseConnected : Prop :=
  ArcConnectedSpace MandelbrotSet

/-! ## Section 5: Hrušák — Almost Disjoint Families and Topology -/

/-- Existence of a `⁺`-Ramsey MAD family in ZFC
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 2.5 (Hrušák [80]), p. 604;
Type A (ZFC)]. Does there exist in ZFC a MAD family `𝒜` on `ℕ` such that every `ℐ⁺(𝒜)`-branching
tree on `ℕ^{<ω}` has a branch whose range lies in `ℐ⁺(𝒜)`? -/
def HrusakPlusRamseyMadFamilyZfc : Prop :=
  ∃ 𝒜 : Set (Set ℕ), IsMADFamily 𝒜 ∧
    ∀ T : ∀ n : ℕ, Set (Fin n → ℕ), (T 0).Nonempty →
      (∀ (n : ℕ) (t : Fin n → ℕ), t ∈ T n →
        IsInAdPositive 𝒜 {k : ℕ | ∃ s ∈ T (n + 1),
          (∀ i : Fin n, s i.castSucc = t i) ∧ s (Fin.last n) = k}) →
      ∃ b : ℕ → ℕ, (∀ n : ℕ, (fun i : Fin n => b i.val) ∈ T n) ∧ IsInAdPositive 𝒜 (range b)

/-- Consistency of no strongly maximal eventually different family
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 5.6 (Raghavan [133]), p. 614;
Type C (Consistency)]. Is it consistent with ZFC that there is no strongly maximal eventually
different family of functions in `ℕ → ℕ`? -/
def RaghavanNoStronglyMaximalEdFamilyConsistent : Prop :=
  ¬ ∃ ℰ : Set (ℕ → ℕ), IsStronglyMaximalED ℰ

/-- Existence of a weakly tight MAD family in ZFC
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Sec. 7 (before Theorem 7.9,
Raghavan--Steprāns), p. 621; Type A (ZFC)]. Does there exist in ZFC a weakly tight MAD family
on `ℕ`? -/
def RaghavanStepransWeaklyTightMadFamilyZfc : Prop :=
  ∃ 𝒜 : Set (Set ℕ), IsWeaklyTightMAD 𝒜

/-- Existence of a Katětov-maximal MAD family in ZFC
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 7.15(1), p. 621; Type A (ZFC)].
Does there exist in ZFC a `K`-maximal MAD family on `ℕ`? -/
def HrusakKatetovMaximalMadFamilyZfc : Prop :=
  ∃ 𝒜 : Set (Set ℕ), IsKatetovMaximalMAD 𝒜

/-- Existence of a Katětov-uniform MAD family in ZFC
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 7.15(2), p. 621; Type A (ZFC)].
Does there exist in ZFC a `K`-uniform MAD family on `ℕ`? -/
def HrusakKatetovUniformMadFamilyZfc : Prop :=
  ∃ 𝒜 : Set (Set ℕ), IsKatetovUniformMAD 𝒜

/-- Every Katětov-maximal MAD family is weakly tight
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 7.15(3) (weakly tight case),
p. 621; Type A (ZFC)]. Must every `K`-maximal MAD family on `ℕ` be weakly tight? -/
def HrusakKatetovMaximalMadIsWeaklyTight : Prop :=
  ∀ 𝒜 : Set (Set ℕ), IsKatetovMaximalMAD 𝒜 → IsWeaklyTightMAD 𝒜

/-- Every Katětov-maximal MAD family is tight
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 7.15(3) (tight case), p. 621;
Type A (ZFC)]. Must every `K`-maximal MAD family on `ℕ` be tight (`ℵ₀`-MAD)? -/
def HrusakKatetovMaximalMadIsTight : Prop :=
  ∀ 𝒜 : Set (Set ℕ), IsKatetovMaximalMAD 𝒜 → IsTightMAD 𝒜

/-- Consistency of a Katětov-maximal MAD family of cardinality less than the continuum
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 7.15(4), p. 621; Type C
(Consistency)]. Is it consistent with ZFC that there exists a `K`-maximal MAD family `𝒜` on `ℕ`
with `#𝒜 < 𝔠`? -/
def HrusakKatetovMaximalMadSizeLtContinuumConsistent : Prop :=
  ∃ 𝒜 : Set (Set ℕ), IsKatetovMaximalMAD 𝒜 ∧ #𝒜 < Cardinal.continuum.{0}

/-- Non-existence of a Katětov-largest MAD family in ZFC
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 7.15(5), p. 621; Type A (ZFC)].
Is it provable in ZFC that no MAD family on `ℕ` is Katětov above every MAD family? -/
def HrusakNoKatetovLargestMadFamilyZfc : Prop :=
  ¬ ∃ 𝒜 : Set (Set ℕ), IsMADFamily 𝒜 ∧ ∀ ℬ : Set (Set ℕ), IsMADFamily ℬ → IsKatetovBelowAd ℬ 𝒜

/-- ZFC MAD family whose Mrówka--Isbell space has a pseudocompact Vietoris hyperspace
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 8.5 (Hrušák--Martínez-Ruiz),
p. 622; Type A (ZFC)]. Does there exist in ZFC a MAD family `𝒜` on `ℕ` such that the Vietoris
hyperspace `2^{Ψ(𝒜)}` is pseudocompact? -/
def HrusakZfcMadFamilyPseudocompactVietorisHyperspace : Prop :=
  ∃ 𝒜 : Set (Set ℕ), IsMADFamily 𝒜 ∧
    @PseudocompactSpace (@VietorisHyperspace (ℕ ⊕ 𝒜) (psiTopology 𝒜))
      (@instTopologicalSpaceVietoris (ℕ ⊕ 𝒜) (psiTopology 𝒜))

/-- ZFC Mrówka--Isbell compactum `F(𝒜)` with few operators on `C(F(𝒜))`
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 9.5 (Koszmider [101]), p. 625;
Type A (ZFC)]. Does there exist in ZFC an infinite AD family `𝒜` such that every bounded linear
operator `T : C(F(𝒜)) → C(F(𝒜))` decomposes as `cI + S` where `range S` lies in a subspace
Banach-isomorphic to `c₀`? -/
def KoszmiderZfcPsiCompactFewOperators : Prop :=
  ∃ (𝒜 : Set (Set ℕ)) (K : Type) (_ : TopologicalSpace K) (infPt : K),
    IsAlmostDisjointFamily 𝒜 ∧ 𝒜.Infinite ∧ CompactSpace K ∧ T2Space K ∧
    Nonempty (@Homeomorph (ℕ ⊕ 𝒜) {x : K // x ≠ infPt} (psiTopology 𝒜) _) ∧
    ∀ T : C(K, ℝ) → C(K, ℝ), IsBoundedLinearCK T →
      ∃ (c : ℝ) (i : C(OnePoint ℕ, ℝ) → C(K, ℝ)),
        IsBoundedLinearCK i ∧
        (∃ a : ℝ, 0 < a ∧ ∀ (g : C(OnePoint ℕ, ℝ)) (r : ℝ), 0 ≤ r →
          (∀ x, |i g x| ≤ r) → ∀ y, a * |g y| ≤ r) ∧
        ∀ f : C(K, ℝ), ∃ g : C(OnePoint ℕ, ℝ), ∀ x : K, T f x = c * f x + i g x

/-- Under MA, equal-cardinality small AD families yield isomorphic Banach spaces `C(F(𝒜))`
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 9.6(1) (Koszmider [101]), p. 625;
Type B (Conditional)]. Assuming Martin's Axiom, if two infinite AD families `𝒜` and `𝒜'` satisfy
`#𝒜 = #𝒜' < 𝔠`, must `C(F(𝒜))` and `C(F(𝒜'))` be isomorphic as Banach spaces? -/
def KoszmiderMaSmallEqualCardAdIsomorphicCf : Prop :=
  MartinsAxiom →
  ∀ (𝒜 𝒜' : Set (Set ℕ)) (K K' : Type) [TopologicalSpace K] [TopologicalSpace K']
    (p : K) (p' : K'),
    IsAlmostDisjointFamily 𝒜 → IsAlmostDisjointFamily 𝒜' →
    #𝒜 = #𝒜' → #𝒜 < Cardinal.continuum.{0} →
    CompactSpace K → T2Space K → CompactSpace K' → T2Space K' →
    Nonempty (@Homeomorph (ℕ ⊕ 𝒜) {x : K // x ≠ p} (psiTopology 𝒜) _) →
    Nonempty (@Homeomorph (ℕ ⊕ 𝒜') {x : K' // x ≠ p'} (psiTopology 𝒜') _) →
    AreBanachIsomorphicCK K K'

/-- Under MA, small AD families yield `C(F(𝒜))` isomorphic to its square
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 9.6(2) (Koszmider [101]), p. 625;
Type B (Conditional)]. Assuming Martin's Axiom, if an infinite AD family `𝒜` satisfies `#𝒜 < 𝔠`,
must `C(F(𝒜))` be Banach-isomorphic to `C(F(𝒜)) × C(F(𝒜))`? -/
def KoszmiderMaSmallAdCfIsomorphicSquare : Prop :=
  MartinsAxiom →
  ∀ (𝒜 : Set (Set ℕ)) (K : Type) [TopologicalSpace K] (p : K),
    IsAlmostDisjointFamily 𝒜 → #𝒜 < Cardinal.continuum.{0} →
    CompactSpace K → T2Space K →
    Nonempty (@Homeomorph (ℕ ⊕ 𝒜) {x : K // x ≠ p} (psiTopology 𝒜) _) →
    AreBanachIsomorphicCK K (K ⊕ K)

/-- ZFC equal-cardinality AD families with non-isomorphic Banach spaces `C(F(𝒜))`
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 9.6(3) (Koszmider [101]), p. 625;
Type A (ZFC)]. Do there exist in ZFC two AD families `𝒜` and `𝒜'` of equal cardinality such that
`C(F(𝒜))` and `C(F(𝒜'))` are not Banach-isomorphic? -/
def KoszmiderZfcEqualCardAdNonisomorphicCf : Prop :=
  ∃ (𝒜 𝒜' : Set (Set ℕ)) (K K' : Type) (_ : TopologicalSpace K) (_ : TopologicalSpace K')
    (p : K) (p' : K'),
    IsAlmostDisjointFamily 𝒜 ∧ IsAlmostDisjointFamily 𝒜' ∧ #𝒜 = #𝒜' ∧
    CompactSpace K ∧ T2Space K ∧ CompactSpace K' ∧ T2Space K' ∧
    Nonempty (@Homeomorph (ℕ ⊕ 𝒜) {x : K // x ≠ p} (psiTopology 𝒜) _) ∧
    Nonempty (@Homeomorph (ℕ ⊕ 𝒜') {x : K' // x ≠ p'} (psiTopology 𝒜') _) ∧
    ¬ AreBanachIsomorphicCK K K'

/-- Consistency of a uniform finite upper bound on the sequential order of compact sequential spaces
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Sec. 10.1 (after Problem 10.6, Dow [45]),
p. 628; Type C (Consistency)]. Is it consistent with ZFC that there exists `n : ℕ` such that
every compact Hausdorff sequential space has sequential order at most `n`? -/
def DowUniformFiniteBoundCompactSequentialOrderConsistent : Prop :=
  ∃ n : ℕ, ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → SequentialSpace X → HasFiniteSequentialOrderLe X n

/-- ZFC countable regular Fréchet--Urysohn space of uncountable `π`-weight
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 10.10 (Juhász), p. 629;
Type A (ZFC)]. Does there exist in ZFC a countable regular `T₁` Fréchet--Urysohn space of
uncountable `π`-weight? -/
def JuhaszZfcCountableFrechetUncountablePiWeight : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Countable X ∧ RegularSpace X ∧ T1Space X ∧ FrechetUrysohnSpace X ∧ ℵ₀ < topPiWeight X

/-- Consistency of `𝔞⁺(ℵ₁) = ℵ₁ < 𝔠` for extending AD families of size `ℵ₁` to MAD families
[hart-van-mill-simon-2014-recent-progress-iii, Hrušák, Problem 11.2 (Fuchino--Geschke--Soukup
[70]), p. 631; Type C (Consistency)]. Is it consistent with ZFC that `ℵ₁ < 𝔠` and every AD
family on `ℕ` of size `ℵ₁` extends to a MAD family by adding at most `ℵ₁` many sets? -/
def FuchinoGeschkeSoukupAPlusAlephOneEqualsAlephOneLtContinuum : Prop :=
  ℵ₁ < Cardinal.continuum.{0} ∧
  ∀ 𝒜 : Set (Set ℕ), IsAlmostDisjointFamily 𝒜 → #𝒜 = ℵ₁ →
    ∃ ℬ : Set (Set ℕ), #ℬ ≤ ℵ₁ ∧ IsMADFamily (𝒜 ∪ ℬ)

/-! ## Section 6: Repovš & Semenov — Continuous Selections of Multivalued Mappings -/

/-- `G_δ`-selection characterization of paracompact `C`-spaces
[hart-van-mill-simon-2014-recent-progress-iii, Repovš--Semenov, Problem 2.6 (paracompact case,
Repovš--Semenov [88]), p. 713; Type A (ZFC)]. If a paracompact Hausdorff space `X` has the
property that every l.s.c. multivalued map from `X` into any `G_δ` subset `Y` of a Banach space
with nonempty convex closed-in-`Y` values admits a continuous selection, must `X` be a `C`-space? -/
def RepovsSemenovGDeltaSelectionImpliesParacompactCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → T2Space X →
    (∀ (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B] (Y : Set B) (F : X → Set Y),
      CompleteSpace B → IsGδ Y →
      (∀ x : X, (F x).Nonempty ∧ IsClosed (F x) ∧ IsRealConvex (Subtype.val '' F x)) →
      (∀ U : Set Y, IsOpen U → IsOpen {x : X | (F x ∩ U).Nonempty}) →
      ∃ f : X → Y, Continuous f ∧ ∀ x : X, f x ∈ F x) →
    IsCSpace X

/-- `G_δ`-selection characterization of compact Hausdorff `C`-spaces
[hart-van-mill-simon-2014-recent-progress-iii, Repovš--Semenov, Problem 2.6 (compact case,
Repovš--Semenov [88]), p. 713; Type A (ZFC)]. If a compact Hausdorff space `X` satisfies the
`G_δ`-subset convex selection property for all Banach spaces, must `X` be a `C`-space? -/
def RepovsSemenovGDeltaSelectionImpliesCompactCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∀ (B : Type) [NormedAddCommGroup B] [NormedSpace ℝ B] (Y : Set B) (F : X → Set Y),
      CompleteSpace B → IsGδ Y →
      (∀ x : X, (F x).Nonempty ∧ IsClosed (F x) ∧ IsRealConvex (Subtype.val '' F x)) →
      (∀ U : Set Y, IsOpen U → IsOpen {x : X | (F x ∩ U).Nonempty}) →
      ∃ f : X → Y, Continuous f ∧ ∀ x : X, f x ∈ F x) →
    IsCSpace X

/-- Coincidence of weakly infinite-dimensional compacta and `C`-spaces
[hart-van-mill-simon-2014-recent-progress-iii, Repovš--Semenov, Sec. 2 (after Theorem 2.7),
p. 713; also Sakai--Scheepers, Sec. 3, p. 750; Type A (ZFC)]. Is every weakly
infinite-dimensional compact metrizable space selectively screenable (a `C`-space)? -/
def AlexandroffAddisGreshamWidCompactMetricIsCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsWeaklyInfiniteDimensional X → IsCSpace X

/-- Dobrowolski's problem: is `ℓ^{1/2}` an absolute selector for paracompact spaces?
[hart-van-mill-simon-2014-recent-progress-iii, Repovš--Semenov, Problem 3.1 (paracompact case,
Dobrowolski), p. 716; Type A (ZFC)]. Does every l.s.c. multivalued map from a paracompact
Hausdorff space into the non-locally-convex `F`-space `ℓ^{1/2}` with nonempty closed convex
values admit a continuous single-valued selection? -/
def DobrowolskiLHalfAbsoluteSelectorParacompact : Prop :=
  let LHalf : Type :=
    {x : ℕ → ℝ // ∃ M : ℝ, ∀ m : ℕ, (Finset.range m).sum (fun n => Real.sqrt |x n|) ≤ M}
  let tLHalf : TopologicalSpace LHalf := TopologicalSpace.generateFrom
    {U : Set LHalf | ∃ (x : LHalf) (ε : ℝ), 0 < ε ∧
      U = {y : LHalf | ∀ m : ℕ, (Finset.range m).sum (fun n => Real.sqrt |x.val n - y.val n|) < ε}}
  let isConv (S : Set LHalf) : Prop :=
    ∀ x ∈ S, ∀ y ∈ S, ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
      ∃ z ∈ S, ∀ n : ℕ, z.val n = (1 - t) * x.val n + t * y.val n
  ∀ (X : Type) [TopologicalSpace X] (F : X → Set LHalf),
    ParacompactSpace X → T2Space X →
    (∀ x : X, (F x).Nonempty ∧ @IsClosed LHalf tLHalf (F x) ∧ isConv (F x)) →
    (∀ U : Set LHalf, @IsOpen LHalf tLHalf U → IsOpen {x : X | (F x ∩ U).Nonempty}) →
    ∃ f : X → LHalf, @Continuous X LHalf _ tLHalf f ∧ ∀ x : X, f x ∈ F x

/-- Dobrowolski's problem: is `ℓ^{1/2}` an absolute selector for compact metrizable spaces?
[hart-van-mill-simon-2014-recent-progress-iii, Repovš--Semenov, Problem 3.1 (compact metrizable
case, Dobrowolski), p. 716; Type A (ZFC)]. Does every l.s.c. multivalued map from a compact
metrizable space into `ℓ^{1/2}` with nonempty closed convex values admit a continuous selection? -/
def DobrowolskiLHalfAbsoluteSelectorCompactMetric : Prop :=
  let LHalf : Type :=
    {x : ℕ → ℝ // ∃ M : ℝ, ∀ m : ℕ, (Finset.range m).sum (fun n => Real.sqrt |x n|) ≤ M}
  let tLHalf : TopologicalSpace LHalf := TopologicalSpace.generateFrom
    {U : Set LHalf | ∃ (x : LHalf) (ε : ℝ), 0 < ε ∧
      U = {y : LHalf | ∀ m : ℕ, (Finset.range m).sum (fun n => Real.sqrt |x.val n - y.val n|) < ε}}
  let isConv (S : Set LHalf) : Prop :=
    ∀ x ∈ S, ∀ y ∈ S, ∀ t : ℝ, 0 ≤ t → t ≤ 1 →
      ∃ z ∈ S, ∀ n : ℕ, z.val n = (1 - t) * x.val n + t * y.val n
  ∀ (X : Type) [TopologicalSpace X] (F : X → Set LHalf),
    CompactSpace X → MetrizableSpace X →
    (∀ x : X, (F x).Nonempty ∧ @IsClosed LHalf tLHalf (F x) ∧ isConv (F x)) →
    (∀ U : Set LHalf, @IsOpen LHalf tLHalf U → IsOpen {x : X | (F x ∩ U).Nonempty}) →
    ∃ f : X → LHalf, @Continuous X LHalf _ tLHalf f ∧ ∀ x : X, f x ∈ F x

/-- Existence of a non-locally-convex `F`-space that is an absolute selector
[hart-van-mill-simon-2014-recent-progress-iii, Repovš--Semenov, Sec. 3 (before Problem 3.1),
p. 716; Type A (ZFC)]. Does there exist a non-locally-convex completely metrizable topological
vector space `E` that satisfies Michael's convex selection theorem for all paracompact Hausdorff
domains? -/
def RepovsSemenovNonLocallyConvexFSpaceAbsoluteSelector : Prop :=
  ∃ (E : Type) (_ : AddCommGroup E) (_ : Module ℝ E) (_ : TopologicalSpace E),
    T2Space E ∧ IsCompletelyMetrizableSpace E ∧
    Continuous (fun p : E × E => p.1 + p.2) ∧
    Continuous (fun p : ℝ × E => p.1 • p.2) ∧
    (∃ U : Set E, IsOpen U ∧ (0 : E) ∈ U ∧
      ∀ V : Set E, IsOpen V → (0 : E) ∈ V → IsRealConvex V → ¬ (V ⊆ U)) ∧
    ∀ (X : Type) [TopologicalSpace X] (F : X → Set E),
      ParacompactSpace X → T2Space X →
      (∀ x : X, (F x).Nonempty ∧ IsClosed (F x) ∧ IsRealConvex (F x)) →
      (∀ U : Set E, IsOpen U → IsOpen {x : X | (F x ∩ U).Nonempty}) →
      ∃ f : X → E, Continuous f ∧ ∀ x : X, f x ∈ F x

/-- Reflexive Banach space version of the Choban--Gutev--Nedev selection problem
[hart-van-mill-simon-2014-recent-progress-iii, Repovš--Semenov, Sec. 4 (after Theorem 4.12),
p. 724; Type A (ZFC)]. Does every l.s.c. multivalued map with nonempty closed convex values from
a countably paracompact collectionwise normal `T₁` space into a reflexive Banach space admit a
continuous selection? -/
def ChobanGutevNedevReflexiveBanachSelection : Prop :=
  ∀ (X B : Type) [TopologicalSpace X] [NormedAddCommGroup B] [NormedSpace ℝ B] (F : X → Set B),
    T1Space X → CountablyParacompactSpace X → IsCollectionwiseNormal X → IsReflexiveBanach B →
    (∀ x : X, (F x).Nonempty ∧ IsClosed (F x) ∧ IsRealConvex (F x)) →
    (∀ U : Set B, IsOpen U → IsOpen {x : X | (F x ∩ U).Nonempty}) →
    ∃ f : X → B, Continuous f ∧ ∀ x : X, f x ∈ F x

/-- Continuous splitting of Minkowski sums of closed convex sets in Banach spaces
[hart-van-mill-simon-2014-recent-progress-iii, Repovš--Semenov, Problem 7.5 (Banach space case,
Repovš--Semenov [90]), p. 738; Type A (ZFC)]. If `A` and `B` are closed convex subsets of a
Banach space `Y` and `C = A + B`, do there always exist continuous `a : C → A` and `b : C → B`
such that `c = a(c) + b(c)` for all `c ∈ C`? -/
def RepovsSemenovMinkowskiSumContinuousSplittingBanach : Prop :=
  ∀ (Y : Type) [NormedAddCommGroup Y] [NormedSpace ℝ Y] (A B : Set Y),
    CompleteSpace Y → IsClosed A → IsRealConvex A → IsClosed B → IsRealConvex B →
    let C : Set Y := {z : Y | ∃ x ∈ A, ∃ y ∈ B, z = x + y}
    ∃ (a : C → A) (b : C → B), Continuous a ∧ Continuous b ∧
      ∀ c : C, c.val = (a c).val + (b c).val

/-- Continuous splitting of Minkowski sums of closed convex sets in Euclidean space `ℝ^n`
[hart-van-mill-simon-2014-recent-progress-iii, Repovš--Semenov, Problem 7.5 (finite-dimensional
case, Repovš--Semenov [90]), p. 738; Type A (ZFC)]. For closed convex subsets `A, B ⊆ ℝ^n`,
does their Minkowski sum `C = A + B` always admit continuous splitting maps `a : C → A`,
`b : C → B` with `c = a(c) + b(c)`? -/
def RepovsSemenovMinkowskiSumContinuousSplittingEuclidean : Prop :=
  ∀ (n : ℕ) (A B : Set (Fin n → ℝ)),
    IsClosed A → IsRealConvex A → IsClosed B → IsRealConvex B →
    let C : Set (Fin n → ℝ) := {z | ∃ x ∈ A, ∃ y ∈ B, z = x + y}
    ∃ (a : C → A) (b : C → B), Continuous a ∧ Continuous b ∧
      ∀ c : C, c.val = (a c).val + (b c).val

/-! ## Section 7: Sakai & Scheepers — Combinatorics of Open Covers -/

/-- Consistency of `|X| ≤ w(X)` for all `T₁` Rothberger spaces
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 4.15, p. 757;
Type C (Consistency)]. Is it consistent with ZFC that every `T₁` Rothberger space `X` satisfies
`#X ≤ w(X)`? -/
def ScheepersT1RothbergerCardLeWeightConsistent : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsRothbergerSpace X → #X ≤ topWeight X

/-- ZFC existence of a metrizable `γ`-space of cardinality `𝔭`
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Sec. 4.3 (after Theorem 4.17,
Gerlits--Nagy / Orenshtein--Tsaban), p. 759; Type A (ZFC)]. Does there exist in ZFC a metrizable
`γ`-space of cardinality equal to the pseudointersection number `𝔭`? -/
def GerlitsNagyMetrizableGammaSpaceCardP : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    MetrizableSpace X ∧ IsGammaSpace X ∧ #X = pseudoIntersectionNumber

/-- Equivalence of `γ`-spaces and Gerlits--Nagy `(σ)`-spaces in ZFC
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 4.44 (general case,
Gerlits--Nagy [86]), p. 767; Type A (ZFC)]. Is every Tychonoff space with Gerlits--Nagy's
property `(σ)` (`X ∈ L(𝒰)` for every open `ω`-cover `𝒰`) necessarily a `γ`-space in ZFC? -/
def GerlitsNagySigmaPropertyImpliesGammaSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ 𝒰 ∈ omegaCovers X, ∀ ℒ : Set (Set X), 𝒰 ⊆ ℒ →
      (∀ A : ℕ → Set X, (∀ n, A n ∈ ℒ) →
        (⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, A k.val) ∈ ℒ) →
      (univ : Set X) ∈ ℒ) →
    IsGammaSpace X

/-- Equivalence of `γ`-spaces and Gerlits--Nagy `(σ)`-spaces for separable metrizable spaces
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 4.44 (metrizable case,
Gerlits--Nagy [86]), p. 767; Type A (ZFC)]. Is every separable metrizable space with
Gerlits--Nagy's property `(σ)` necessarily a `γ`-space in ZFC? -/
def GerlitsNagyMetricSigmaPropertyImpliesGammaSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    SeparableSpace X → MetrizableSpace X →
    (∀ 𝒰 ∈ omegaCovers X, ∀ ℒ : Set (Set X), 𝒰 ⊆ ℒ →
      (∀ A : ℕ → Set X, (∀ n, A n ∈ ℒ) →
        (⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, A k.val) ∈ ℒ) →
      (univ : Set X) ∈ ℒ) →
    IsGammaSpace X

/-- Removing `ω`-shrinkability in the Reznichenko characterization of `C_p(X)`
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Sec. 4.5 (after Theorem 4.48,
Sakai), p. 768; Type A (ZFC)]. For a Tychonoff space `X`, if `C_p(X)` has the Reznichenko
(weakly Fréchet--Urysohn) property, must every open `ω`-cover `𝒰` of `X` (not only
`ω`-shrinkable ones) admit pairwise disjoint finite subfamilies `ℱ_n ⊆ 𝒰` such that
`{⋃₀ ℱ_n | n}` is an `ω`-cover of `X`? -/
def SakaiReznichenkoCpRemoveOmegaShrinkable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (f : CpSpace X) (A : Set (CpSpace X)), f ∈ closure A →
      ∃ F : ℕ → Finset (CpSpace X),
        (∀ n, (↑(F n) : Set (CpSpace X)) ⊆ A) ∧
        Pairwise (fun m n => Disjoint (F m) (F n)) ∧
        ∀ U : Set (CpSpace X), IsOpen U → f ∈ U →
          {n : ℕ | ((↑(F n) : Set (CpSpace X)) ∩ U).Nonempty}ᶜ.Finite) →
    ∀ 𝒰 ∈ omegaCovers X,
      ∃ ℱ : ℕ → Set (Set X),
        (∀ n, (ℱ n).Finite ∧ ℱ n ⊆ 𝒰) ∧ Pairwise (fun m n => Disjoint (ℱ m) (ℱ n)) ∧
        IsOmegaCover (range (fun n => ⋃₀ ℱ n))

/-- Removing `ω`-shrinkability in the Pytkeev characterization of `C_p(X)`
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Sec. 4.5 (after Theorem 4.48,
Sakai), p. 768; Type A (ZFC)]. For a Tychonoff space `X`, if `C_p(X)` has the Pytkeev property,
must every open `ω`-cover `𝒰` of `X` (not only `ω`-shrinkable ones) admit infinite subfamilies
`𝒰_n ⊆ 𝒰` such that `{⋂₀ 𝒰_n | n}` is an `ω`-cover of `X`? -/
def SakaiPytkeevCpRemoveOmegaShrinkable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ (f : CpSpace X) (A : Set (CpSpace X)), f ∈ closure (A \ {f}) →
      ∃ B : ℕ → Set (CpSpace X), (∀ n, (B n).Infinite ∧ B n ⊆ A) ∧
        ∀ U : Set (CpSpace X), IsOpen U → f ∈ U → ∃ n, B n ⊆ U) →
    ∀ 𝒰 ∈ omegaCovers X,
      ∃ 𝒱 : ℕ → Set (Set X),
        (∀ n, (𝒱 n).Infinite ∧ 𝒱 n ⊆ 𝒰) ∧
        ∀ F : Finset X, ∃ n : ℕ, (↑F : Set X) ⊆ ⋂₀ 𝒱 n

/-- Scheepers's conjecture: perfectly normal strongly zero-dimensional `S₁(Γ_clopen, Γ)` implies
`S₁(Γ, Γ)` [hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Conjecture 4.50,
p. 769; Type A (ZFC)]. If a perfectly normal strongly zero-dimensional space `X` satisfies
`S₁(Γ_clopen, Γ)` (equivalently `C_p(X)` has `(α₂)`), must `X` satisfy `S₁(Γ, Γ)`? -/
def ScheepersConjecturePerfectlyNormalWqnImpliesS1GammaGamma : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    PerfectlyNormalSpace X → StronglyZeroDimensional X →
    SelectionS1 {𝒰 ∈ gammaCovers X | ∀ U ∈ 𝒰, IsClopen U} (gammaCovers X) →
    SelectionS1 (gammaCovers X) (gammaCovers X)

/-- Scheepers's conjecture on the real line: every `wQN` set of reals satisfies `S₁(Γ, Γ)`
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Conjecture 4.50 (sets of reals
reduction), p. 769; Type A (ZFC)]. Does every `wQN` subspace of `ℝ` satisfy `S₁(Γ, Γ)`? -/
def ScheepersConjectureRealsWqnImpliesS1GammaGamma : Prop :=
  ∀ X : Set ℝ, IsWqnSpace X → SelectionS1 (gammaCovers X) (gammaCovers X)

/-- Every perfectly normal `wQN`-space has property `(USC)_s`
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 4.59 (Ohta--Sakai
[124]), p. 772; Type A (ZFC)]. For every perfectly normal `wQN`-space `X` and every sequence of
upper semicontinuous functions `f_n : X → [0, 1]` converging pointwise to `0`, do there exist a
subsequence `f_{k_j}` and continuous `g_j : X → [0, 1]` with `f_{k_j} ≤ g_j` and `g_j → 0`
pointwise? -/
def OhtaSakaiPerfectlyNormalWqnHasPropertyUscS : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    PerfectlyNormalSpace X → IsWqnSpace X →
    ∀ f : ℕ → X → Set.Icc (0 : ℝ) 1,
      (∀ n (r : ℝ), IsOpen {x : X | (f n x).val < r}) →
      (∀ x : X, Tendsto (fun n => (f n x).val) atTop (𝓝 0)) →
      ∃ (k : ℕ → ℕ) (g : ℕ → C(X, Set.Icc (0 : ℝ) 1)),
        StrictMono k ∧ (∀ n x, (f (k n) x).val ≤ (g n x).val) ∧
        ∀ x : X, Tendsto (fun n => (g n x).val) atTop (𝓝 0)

/-- Productively Lindelöf metrizable spaces are `σ`-compact in ZFC
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 5.7 (metrizable case,
Michael), p. 776; Type A (ZFC)]. Is every productively Lindelöf metrizable space `σ`-compact
without assuming CH? -/
def MichaelProductivelyLindelofMetrizableSigmaCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    MetrizableSpace X → IsProductivelyLindelof X → SigmaCompactSpace X

/-- Productively Lindelöf regular spaces are Menger in ZFC
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 5.7 / Sec. 5.1 (after
Theorem 5.8, Alas--Aurichi--Junqueira--Tall), p. 776; Type A (ZFC)]. Is every productively
Lindelöf regular `T₁` space necessarily a Menger space in ZFC? -/
def TallProductivelyLindelofRegularIsMenger : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsProductivelyLindelof X → IsMengerSpace X

/-- Small productively Lindelöf spaces with `G_δ` compact subsets are Menger
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 5.9 (Tall [181]),
p. 777; Type A (ZFC)]. If `X` is a productively Lindelöf regular `T₁` space of weight and
cardinality at most `ℵ₁` in which every compact subset is `G_δ`, must `X` be Menger? -/
def TallProductivelyLindelofCompactGDeltaAlephOneIsMenger : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsProductivelyLindelof X →
    (∀ K : Set X, IsCompact K → IsGδ K) →
    topWeight X ≤ ℵ₁ → #X ≤ ℵ₁ → IsMengerSpace X

/-- Product of `S_c(𝒪, 𝒪)` spaces when one factor satisfies `S_fin(Ω, Ω^{gp})`
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 6.6, p. 783;
Type A (ZFC)]. If metrizable spaces `X` and `Y` are selectively screenable (`C`-spaces) and `X`
satisfies `S_fin(Ω, Ω^{gp})` (all finite powers of `X` are Hurewicz), must `X × Y` be a
`C`-space? -/
def SakaiScheepersCSpaceTimesOmegaGroupableHurewiczIsCSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    MetrizableSpace X → MetrizableSpace Y → IsCSpace X → IsCSpace Y →
    SelectionSfin (omegaCovers X) {𝒰 | IsOmegaGroupableCover 𝒰} →
    IsCSpace (X × Y)

/-- Finite powers of `S_c(𝒪, 𝒪)` spaces satisfying `S_fin(Ω, 𝒪^{gp})`
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 6.7, p. 783;
Type A (ZFC)]. If a metrizable space `X` satisfies `S_c(𝒪, 𝒪)` and `S_fin(Ω, 𝒪^{gp})`, must
every finite power `X^n` satisfy `S_c(𝒪, 𝒪)`? -/
def SakaiScheepersCSpaceWithSfinOmegaGroupableFinitePowersCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    MetrizableSpace X → IsCSpace X →
    SelectionSfin (omegaCovers X) {𝒰 | IsGroupableOpenCover 𝒰} →
    IsCSpace (Fin n → X)

/-- Product of a Sierpiński set with an `S_c(𝒪, 𝒪)` and `S_fin(Ω, 𝒪^{gp})` metrizable space
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Problem 6.13, p. 784;
Type A (ZFC)]. If `X ⊆ ℝ` is a Sierpiński set and `Y` is a metrizable space satisfying
`S_c(𝒪, 𝒪)` and `S_fin(Ω, 𝒪^{gp})`, must `X × Y` be selectively screenable? -/
def BabinkostovaScheepersSierpinskiTimesCSpaceIsCSpace : Prop :=
  ∀ (X : Set ℝ) (Y : Type) [TopologicalSpace Y],
    IsSierpinskiSet X → MetrizableSpace Y → IsCSpace Y →
    SelectionSfin (omegaCovers Y) {𝒰 | IsGroupableOpenCover 𝒰} →
    IsCSpace (X × Y)

/-- Product of `C`-spaces when TWO wins the `ω + ω`-inning Menger game on one factor
[hart-van-mill-simon-2014-recent-progress-iii, Sakai--Scheepers, Sec. 6 (before Problem 6.13),
p. 784; Type A (ZFC)]. If metrizable spaces `X` and `Y` are `C`-spaces and Player TWO has a
winning strategy in the game `G^{ω+ω}_fin(𝒪, 𝒪)` on `X`, must `X × Y` be a `C`-space? -/
def BabinkostovaScheepersTwoWinsOmegaPlusOmegaMengerProductCSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    MetrizableSpace X → MetrizableSpace Y → IsCSpace X → IsCSpace Y →
    (∃ (σ₀ : ∀ n : ℕ, (Fin (n + 1) → Set (Set X)) → Set (Set X))
       (σ₁ : (ℕ → Set (Set X)) → ∀ n : ℕ, (Fin (n + 1) → Set (Set X)) → Set (Set X)),
      ∀ 𝒰₀ 𝒰₁ : ℕ → Set (Set X),
        (∀ n, 𝒰₀ n ∈ openCovers X ∧ 𝒰₁ n ∈ openCovers X) →
        (∀ n, (σ₀ n (fun i => 𝒰₀ i.val)).Finite ∧ σ₀ n (fun i => 𝒰₀ i.val) ⊆ 𝒰₀ n) ∧
        (∀ n, (σ₁ 𝒰₀ n (fun i => 𝒰₁ i.val)).Finite ∧ σ₁ 𝒰₀ n (fun i => 𝒰₁ i.val) ⊆ 𝒰₁ n) ∧
        (⋃ n, ⋃₀ σ₀ n (fun i => 𝒰₀ i.val)) ∪ (⋃ n, ⋃₀ σ₁ 𝒰₀ n (fun i => 𝒰₁ i.val)) = univ) →
    IsCSpace (X × Y)

/-! ## Section 8: Szeptycki & Yajima — Covering Properties -/

/-- Directed open covers having cushioned refinements imply metacompactness
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 2.1 (cushioned case,
Junnila [72]), p. 801; Type A (ZFC)]. If every directed open cover of a `T₁` space `X` has a
cushioned refinement, must `X` be metacompact? -/
def JunnilaDirectedCushionedRefinementImpliesMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X →
    (∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      (∀ U ∈ 𝒰, ∀ V ∈ 𝒰, ∃ W ∈ 𝒰, U ∪ V ⊆ W) →
      ∃ (ι : Type) (F φ : ι → Set X),
        (∀ i, φ i ∈ 𝒰) ∧ (⋃ i, F i = univ) ∧
        ∀ J : Set ι, closure (⋃ i ∈ J, F i) ⊆ ⋃ i ∈ J, φ i) →
    MetacompactSpace X

/-- Directed open covers having `σ`-cushioned refinements imply submetacompactness
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 2.1 (`σ`-cushioned
case, Junnila [72]), p. 801; Type A (ZFC)]. If every directed open cover of a `T₁` space `X`
has a `σ`-cushioned refinement, must `X` be submetacompact? -/
def JunnilaDirectedSigmaCushionedRefinementImpliesSubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X →
    (∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      (∀ U ∈ 𝒰, ∀ V ∈ 𝒰, ∃ W ∈ 𝒰, U ∪ V ⊆ W) →
      ∃ (ι : ℕ → Type) (F φ : ∀ n, ι n → Set X),
        (∀ n i, φ n i ∈ 𝒰) ∧ (⋃ n, ⋃ i, F n i = univ) ∧
        ∀ n (J : Set (ι n)), closure (⋃ i ∈ J, F n i) ⊆ ⋃ i ∈ J, φ n i) →
    IsSubmetacompact X

/-- Suborthocompact spaces with directed `σ`-cushioned refinements are submetacompact
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 2.1 (suborthocompact
case, Yajima [148, Problem 3.2]), p. 801; Type A (ZFC)]. If a suborthocompact `T₁` space `X`
has the property that every directed open cover admits a `σ`-cushioned refinement, must `X` be
submetacompact? -/
def YajimaSuborthocompactDirectedSigmaCushionedIsSubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsSuborthocompact X →
    (∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      (∀ U ∈ 𝒰, ∀ V ∈ 𝒰, ∃ W ∈ 𝒰, U ∪ V ⊆ W) →
      ∃ (ι : ℕ → Type) (F φ : ∀ n, ι n → Set X),
        (∀ n i, φ n i ∈ 𝒰) ∧ (⋃ n, ⋃ i, F n i = univ) ∧
        ∀ n (J : Set (ι n)), closure (⋃ i ∈ J, F n i) ⊆ ⋃ i ∈ J, φ n i) →
    IsSubmetacompact X

/-- Every paracompact Hausdorff space is base-paracompact
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 3 (Porter [120]),
p. 802; Type A (ZFC)]. Does every paracompact Hausdorff space admit a base `ℬ` of cardinality at
most `max ℵ₀ w(X)` such that every open cover has a locally finite refinement contained in `ℬ`? -/
def PorterParacompactIsBaseParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → T2Space X → IsBaseParacompact X

/-- Countably metacompact weakly `θ`-refinable regular spaces are D-spaces
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 3 (Arhangel'skii--
Buzyakova [6]), p. 802; Type A (ZFC)]. Is every regular `T₁` countably metacompact weakly
`θ`-refinable space a D-space? -/
def ArhangelskiiBuzyakovaCountablyMetacompactWeaklyThetaRefinableDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → CountablyMetacompactSpace X → IsWeaklyThetaRefinable X →
    IsDSpace X

/-- Regular spaces whose countable power is hereditarily Lindelöf are D-spaces
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 3.3
(Soukup--Szeptycki), p. 803; Type A (ZFC)]. If `X` is a regular `T₁` space such that `X^ℕ` is
hereditarily Lindelöf, must `X` be a D-space? -/
def SoukupSzeptyckiRegularCountablePowerHLindelofIsDSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → (∀ S : Set (ℕ → X), LindelofSpace S) → IsDSpace X

/-- Every regular Lindelöf space is dually discrete
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 3.4
(van Mill--Tkachuk--Wilson [100]), p. 803; Type A (ZFC)]. Is every regular `T₁` Lindelöf space
dually discrete? -/
def VanMillTkachukWilsonLindelofIsDuallyDiscrete : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → LindelofSpace X → IsDuallyDiscrete X

/-- Locally compact first-countable linearly Lindelöf spaces are Lindelöf
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 3 (Arhangel'skii--
Buzyakova), p. 804; Type A (ZFC)]. Must every locally compact, first-countable, linearly
Lindelöf Hausdorff space be Lindelöf? -/
def ArhangelskiiBuzyakovaLocallyCompactFirstCountableLinearlyLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    LocallyCompactSpace X → T2Space X → FirstCountableTopology X → LinearlyLindelofSpace X →
    LindelofSpace X

/-- ZFC existence of a sequentially linearly Lindelöf non-Lindelöf regular space
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 3 (Kojman--Lubitch
[86]), p. 804; Type A (ZFC)]. Does there exist in ZFC a regular `T₁` sequentially linearly
Lindelöf space that is not Lindelöf? -/
def KojmanLubitchZfcSequentiallyLinearlyLindelofNotLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ IsSequentiallyLinearlyLindelof X ∧ ¬ LindelofSpace X

/-- Subnormality of `X × βX` implies subparacompactness
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 4.3 (`X × βX` case,
Junnila [71], Yajima [149]), p. 806; Type A (ZFC)]. If `X` is a Tychonoff space such that
`X × βX` is subnormal, must `X` be subparacompact? -/
def JunnilaYajimaSubnormalProductStoneCechIsSubparacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSubnormalSpace (X × StoneCech X) → IsSubparacompact X

/-- Subnormality of `X × 2^{L(X)}` implies subparacompactness
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 4.3 (`X × 2^{L(X)}`
case, Junnila [71], Yajima [149]), p. 806; Type A (ZFC)]. If `X` is a Tychonoff space and
`X × {0, 1}^{L(X)}` is subnormal, must `X` be subparacompact? -/
def JunnilaYajimaSubnormalProductCantorCubeLindelofIsSubparacompact : Prop :=
  ∀ (X ι : Type) [TopologicalSpace X],
    T35Space X → #ι = topLindelofDegree X → IsSubnormalSpace (X × (ι → Bool)) →
    IsSubparacompact X

/-- Every paracompact product of Tychonoff spaces is rectangular
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 4.8 (Pasynkov [113]),
p. 809; Type A (ZFC)]. If `X` and `Y` are Tychonoff spaces and `X × Y` is paracompact, must
`X × Y` be rectangular? -/
def PasynkovParacompactProductIsRectangular : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T35Space X → T35Space Y → ParacompactSpace (X × Y) → IsRectangularProduct X Y

/-- Every countably paracompact subspace of `ω₁ × ω₁` is normal
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 4 (Kemoto--Smith--
Szeptycki [80]), p. 809; Type A (ZFC)]. Is every countably paracompact subspace of `ω₁ × ω₁`
normal? -/
def KemotoSmithSzeptyckiCountablyParacompactSubspaceOmegaOneSquareNormal : Prop :=
  ∀ S : Set (OmegaOne × OmegaOne), CountablyParacompactSpace S → NormalSpace S

/-- Existence of a countably paracompact locally compact screenable non-paracompact space
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 4 (Balogh et al. [22]),
p. 810; Type A (ZFC)]. Does there exist a countably paracompact, locally compact, screenable
Hausdorff space that is not paracompact? -/
def BaloghCountablyParacompactLocallyCompactScreenableNonParacompact : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ LocallyCompactSpace X ∧ CountablyParacompactSpace X ∧ IsScreenable X ∧
    ¬ ParacompactSpace X

/-- ZFC existence of a non-normal `Σ`-product of Lašnev spaces
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 4.14 (Kodama),
p. 812; Type A (ZFC)]. Does there exist in ZFC a family of Lašnev spaces whose `Σ`-product is
not normal? -/
def KodamaZfcNonNormalSigmaProductLasnevSpaces : Prop :=
  ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)) (s : ∀ i, X i),
    (∀ i, IsLasnevSpace (X i)) ∧ ¬ NormalSpace (SigmaProductSet s)

/-- Normal `Σ`-products of `β`-spaces with paracompact finite subproducts are collectionwise normal
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 4 (after Problem 4.14,
Yajima), p. 812; Type A (ZFC)]. Is every normal `Σ`-product of regular `β`-spaces whose finite
subproducts are paracompact necessarily collectionwise normal? -/
def YajimaNormalSigmaProductBetaSpacesCwn : Prop :=
  ∀ (I : Type) (X : I → Type) [∀ i, TopologicalSpace (X i)] (s : ∀ i, X i),
    (∀ i, RegularSpace (X i) ∧ T1Space (X i) ∧ IsBetaSpace (X i)) →
    (∀ F : Finset I, ParacompactSpace (∀ i : F, X i.val)) →
    NormalSpace (SigmaProductSet s) → IsCollectionwiseNormal (SigmaProductSet s)

/-- Normal `Σ`-products of paracompact `C`-scattered spaces are collectionwise normal
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 4 (after Problem 4.14,
Yajima), p. 812; Type A (ZFC)]. Is every normal `Σ`-product of paracompact Hausdorff
`C`-scattered spaces necessarily collectionwise normal? -/
def YajimaNormalSigmaProductParacompactCScatteredCwn : Prop :=
  ∀ (I : Type) (X : I → Type) [∀ i, TopologicalSpace (X i)] (s : ∀ i, X i),
    (∀ i, ParacompactSpace (X i) ∧ T2Space (X i) ∧ IsCScatteredSpace (X i)) →
    NormalSpace (SigmaProductSet s) → IsCollectionwiseNormal (SigmaProductSet s)

/-- ZFC existence of two paracompact `β`-spaces whose product is not paracompact
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 4 (Yajima [154]),
p. 812; Type A (ZFC)]. Do there exist in ZFC two paracompact Hausdorff `β`-spaces `X` and `Y`
whose product `X × Y` is not paracompact? -/
def YajimaZfcParacompactBetaSpacesNonParacompactProduct : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    ParacompactSpace X ∧ T2Space X ∧ IsBetaSpace X ∧
    ParacompactSpace Y ∧ T2Space Y ∧ IsBetaSpace Y ∧
    ¬ ParacompactSpace (X × Y)

/-- Product of two paracompact `Σ#`-spaces is paracompact
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 4.15 (Gruenhage [51]),
p. 812; Type A (ZFC)]. If `X` and `Y` are paracompact Hausdorff `Σ#`-spaces, must `X × Y` be
paracompact? -/
def GruenhageProductParacompactSigmaSharpSpacesParacompact : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    ParacompactSpace X → T2Space X → IsSigmaSharpSpace X →
    ParacompactSpace Y → T2Space Y → IsSigmaSharpSpace Y →
    ParacompactSpace (X × Y)

/-- Base-point dependence of normality for `Σ`-products
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Problem 4.16 (van Douwen
[108, P18]), p. 812; Type A (ZFC)]. Can normality of a `Σ`-product of Tychonoff spaces depend on
the choice of base point? -/
def VanDouwenSigmaProductNormalityDependsOnBasePoint : Prop :=
  ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)) (s t : ∀ i, X i),
    (∀ i, T35Space (X i)) ∧ NormalSpace (SigmaProductSet s) ∧ ¬ NormalSpace (SigmaProductSet t)

/-- Base-point dependence of normality for `σ`-products
[hart-van-mill-simon-2014-recent-progress-iii, Szeptycki--Yajima, Sec. 4 (Kemoto--Szeptycki
[82, Q4.2]), p. 813; Type A (ZFC)]. Can normality of a `σ`-product of Tychonoff spaces depend on
the choice of base point? -/
def KemotoSzeptyckiSmallSigmaProductNormalityDependsOnBasePoint : Prop :=
  ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)) (s t : ∀ i, X i),
    (∀ i, T35Space (X i)) ∧ NormalSpace (SmallSigmaProductSet s) ∧
    ¬ NormalSpace (SmallSigmaProductSet t)

/-! ## Section 9: Tkachenko — Paratopological and Semitopological Groups vs. Topological Groups -/

/-- ZFC countably compact Hausdorff paratopological group with discontinuous inversion
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.5 (Guran [46]), p. 828;
Type A (ZFC)]. Does there exist in ZFC a countably compact Hausdorff paratopological group that
is not a topological group? -/
def GuranZfcCountablyCompactHausdorffParatopGroupNotTopGroup : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsParatopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G ∧ ¬ IsTopologicalGroup G

/-- Every Hausdorff initially `ℵ₁`-compact paratopological group is a topological group
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.7 (Hausdorff case), p. 829;
Type A (ZFC)]. Must every Hausdorff initially `ℵ₁`-compact paratopological group be a
topological group? -/
def TkachenkoHausdorffInitiallyAlephOneCompactParatopIsTopGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → IsInitiallyKappaCompact G ℵ₁ → IsTopologicalGroup G

/-- Every `T₁` initially `ℵ₁`-compact paratopological group is a topological group
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.7 (`T₁` case), p. 829;
Type A (ZFC)]. Must every `T₁` initially `ℵ₁`-compact paratopological group be a topological
group? -/
def TkachenkoT1InitiallyAlephOneCompactParatopIsTopGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T1Space G → IsInitiallyKappaCompact G ℵ₁ → IsTopologicalGroup G

/-- Every Hausdorff Lindelöf `P`-space semitopological group is a topological group
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.16, p. 832; Type A (ZFC)].
If `G` is a Hausdorff semitopological group that is a Lindelöf `P`-space, must `G` be a
topological group? -/
def TkachenkoHausdorffLindelofPSpaceSemitopIsTopGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → T2Space G → LindelofSpace G → IsPSpace G → IsTopologicalGroup G

/-- Every compact `G_δ` subset of a Tychonoff paratopological group is dyadic
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.17 (Arhangel'skii [7]),
p. 832; Type A (ZFC)]. If `K` is a compact `G_δ` subset of a Tychonoff (equivalently regular)
paratopological group `H`, must `K` be a dyadic compactum? -/
def ArhangelskiiCompactGDeltaInParatopGroupDyadic : Prop :=
  ∀ (H : Type) [Group H] [TopologicalSpace H] (K : Set H),
    IsParatopologicalGroup H → T35Space H → IsCompact K → IsGδ K → DyadicSpace K

/-- Regular feebly compact separable semitopological groups are topological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.19(a), p. 834;
Type A (ZFC)]. Must every regular `T₁` feebly compact separable semitopological group be a
topological group? -/
def TkachenkoRegularFeeblyCompactSeparableSemitopIsTopGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → RegularSpace G → T1Space G → IsFeeblyCompact G →
    SeparableSpace G → IsTopologicalGroup G

/-- Regular feebly compact countably tight semitopological groups are topological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.19(b), p. 834;
Type A (ZFC)]. Must every regular `T₁` feebly compact countably tight semitopological group be
a topological group? -/
def TkachenkoRegularFeeblyCompactCountablyTightSemitopIsTopGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → RegularSpace G → T1Space G → IsFeeblyCompact G →
    CountablyTightSpace G → IsTopologicalGroup G

/-- Regular feebly compact `k`-space semitopological groups are topological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.19(c), p. 834;
Type A (ZFC)]. Must every regular `T₁` feebly compact semitopological group that is a `k`-space
be a topological group? -/
def TkachenkoRegularFeeblyCompactKSpaceSemitopIsTopGroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → RegularSpace G → T1Space G → IsFeeblyCompact G →
    IsKSpace G → IsTopologicalGroup G

/-- Countably complete regular countably tight semitopological groups are paratopological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.20 (countable tightness
case), p. 834; Type A (ZFC)]. Is every countably complete regular `T₁` semitopological group of
countable tightness a paratopological group? -/
def TkachenkoCountablyCompleteCountablyTightSemitopIsParatop : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → RegularSpace G → T1Space G → IsCountablyCompleteSpace G →
    CountablyTightSpace G → IsParatopologicalGroup G

/-- Countably complete regular separable semitopological groups are paratopological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 3.20 (separable case),
p. 834; Type A (ZFC)]. Is every countably complete regular `T₁` separable semitopological group a
paratopological group? -/
def TkachenkoCountablyCompleteSeparableSemitopIsParatop : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → RegularSpace G → T1Space G → IsCountablyCompleteSpace G →
    SeparableSpace G → IsParatopologicalGroup G

/-- Paratopological group whose associated topological group is Lindelöf `Σ`
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 4.4, p. 843; Type A (ZFC)].
If `G` is a Hausdorff paratopological group whose associated topological group `G^*` is a
Lindelöf `Σ`-space, must `G` itself be a Hausdorff Lindelöf `Σ`-space? -/
def TkachenkoAssociatedLindelofSigmaGroupImpliesParatopLindelofSigma : Prop :=
  ∀ (G : Type) [Group G] [t : TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G →
    @IsLindelofSigmaSpace G (associatedGroupTopology t) →
    ∃ (K M : Type) (_ : TopologicalSpace K) (_ : TopologicalSpace M)
      (F : Set (K × M)) (f : F → G),
      CompactSpace K ∧ T2Space K ∧ SeparableSpace M ∧ MetrizableSpace M ∧
      IsClosed F ∧ Continuous f ∧ Surjective f

/-- Every meager Hausdorff semitopological group is left meager
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Sec. 4.3 (Banakh et al. [17,
Problem 5.3]), p. 847; Type A (ZFC)]. Is every meager Hausdorff semitopological group left
meager (`G = A · C` for some nowhere dense `A` and countable `C`)? -/
def BanakhMeagerSemitopGroupIsLeftMeager : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → T2Space G → IsMeagre (univ : Set G) → IsLeftMeagerGroup G

/-- Every left meager Hausdorff semitopological group is right meager
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Sec. 4.3 (Banakh et al. [17,
Problem 5.4]), p. 847; Type A (ZFC)]. Is every left meager Hausdorff semitopological group right
meager (`G = C · A` for some nowhere dense `A` and countable `C`)? -/
def BanakhLeftMeagerSemitopGroupIsRightMeager : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → T2Space G → IsLeftMeagerGroup G → IsRightMeagerGroup G

/-- Every meager `T₁` paratopological group is shift-meager
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Sec. 4.3 (after Theorem 4.10, Banakh
et al. [17, Problem 5.2]), p. 847; Type A (ZFC)]. Can the Hausdorff hypothesis be weakened to
`T₁` in the shift-meagreness theorem for meager paratopological groups? -/
def BanakhMeagerT1ParatopGroupIsShiftMeager : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T1Space G → IsMeagre (univ : Set G) →
    ∃ (A C : Set G), IsNowhereDense A ∧ C.Countable ∧
      (∀ g : G, ∃ a ∈ A, ∃ c ∈ C, g = a * c) ∧
      (∀ g : G, ∃ c ∈ C, ∃ a ∈ A, g = c * a)

/-- Closure of a feebly compact subgroup of a Hausdorff paratopological group is a subgroup
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 5.2 (Hausdorff case), p. 848;
Type A (ZFC)]. If `N` is a feebly compact subgroup of a Hausdorff paratopological group `G`,
must `closure N` be a subgroup of `G`? -/
def TkachenkoClosureFeeblyCompactSubgroupHausdorffParatopIsSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (N : Subgroup G),
    IsParatopologicalGroup G → T2Space G → IsFeeblyCompact (N : Set G) →
    ∀ x ∈ closure (N : Set G), ∀ y ∈ closure (N : Set G),
      x * y ∈ closure (N : Set G) ∧ x⁻¹ ∈ closure (N : Set G)

/-- Closure of a feebly compact subgroup of a regular paratopological group is a subgroup
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 5.2 (regular case), p. 848;
Type A (ZFC)]. If `N` is a feebly compact subgroup of a regular `T₁` paratopological group `G`,
must `closure N` be a subgroup of `G`? -/
def TkachenkoClosureFeeblyCompactSubgroupRegularParatopIsSubgroup : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (N : Subgroup G),
    IsParatopologicalGroup G → RegularSpace G → T1Space G → IsFeeblyCompact (N : Set G) →
    ∀ x ∈ closure (N : Set G), ∀ y ∈ closure (N : Set G),
      x * y ∈ closure (N : Set G) ∧ x⁻¹ ∈ closure (N : Set G)

/-- Three-space property for 2-pseudocompactness in Hausdorff paratopological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 5.7 (Hausdorff case), p. 851;
Type A (ZFC)]. If `N` is a closed normal subgroup of a Hausdorff paratopological group `G` such
that both `N` and `G/N` are 2-pseudocompact, must `G` be 2-pseudocompact? -/
def TkachenkoTwoPseudocompactThreeSpaceHausdorffParatop : Prop :=
  ∀ (G Q : Type) [Group G] [TopologicalSpace G] [Group Q] [TopologicalSpace Q]
    (N : Subgroup G) (π : G →* Q),
    IsParatopologicalGroup G → T2Space G → IsParatopologicalGroup Q → T2Space Q →
    Continuous π → IsOpenMap π → Surjective π → (∀ g : G, g ∈ N ↔ π g = 1) →
    IsClosed (N : Set G) → IsTwoPseudocompact N → IsTwoPseudocompact Q →
    IsTwoPseudocompact G

/-- Three-space property for 2-pseudocompactness in regular paratopological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 5.7 (regular case), p. 851;
Type A (ZFC)]. If `N` is a closed normal subgroup of a regular `T₁` paratopological group `G`
such that both `N` and `G/N` are 2-pseudocompact, must `G` be 2-pseudocompact? -/
def TkachenkoTwoPseudocompactThreeSpaceRegularParatop : Prop :=
  ∀ (G Q : Type) [Group G] [TopologicalSpace G] [Group Q] [TopologicalSpace Q]
    (N : Subgroup G) (π : G →* Q),
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    IsParatopologicalGroup Q → RegularSpace Q → T1Space Q →
    Continuous π → IsOpenMap π → Surjective π → (∀ g : G, g ∈ N ↔ π g = 1) →
    IsClosed (N : Set G) → IsTwoPseudocompact N → IsTwoPseudocompact Q →
    IsTwoPseudocompact G

/-- ZFC ccc Hausdorff paratopological group with narrowness index at least `𝔠`
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 6.4 (first part), p. 853;
Type A (ZFC)]. Does there exist in ZFC a Hausdorff paratopological group `G` with countable
cellularity `c(G) = ℵ₀` and index of narrowness `In(G) ≥ 𝔠`? -/
def TkachenkoZfcCccParatopGroupNarrownessGeContinuum : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsParatopologicalGroup G ∧ T2Space G ∧
    topCellularity G = ℵ₀ ∧ Cardinal.continuum.{0} ≤ narrownessIndex G

/-- Exponential cellularity upper bound on narrowness index of Hausdorff paratopological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 6.4 (second part), p. 853;
Type A (ZFC)]. Does every Hausdorff paratopological group `G` satisfy `In(G) ≤ 2^{c(G)}`? -/
def TkachenkoParatopGroupNarrownessLeTwoPowCellularity : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → narrownessIndex G ≤ (2 : Cardinal.{0}) ^ topCellularity G

/-- Closures of unions of `G_δ`-sets in Lindelöf `Σ` paratopological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 6.15, p. 856; Type A (ZFC)].
In a Hausdorff paratopological group `H` that is a Lindelöf `Σ`-space, is the closure of the
union of every family of `G_δ`-sets in `H` again a `G_δ`-set? -/
def TkachenkoLindelofSigmaParatopClosureGDeltaUnionIsGDelta : Prop :=
  ∀ (H : Type) [Group H] [TopologicalSpace H],
    IsParatopologicalGroup H → T2Space H →
    (∃ (K M : Type) (_ : TopologicalSpace K) (_ : TopologicalSpace M)
      (F : Set (K × M)) (f : F → H),
      CompactSpace K ∧ T2Space K ∧ SeparableSpace M ∧ MetrizableSpace M ∧
      IsClosed F ∧ Continuous f ∧ Surjective f) →
    ∀ ℱ : Set (Set H), (∀ A ∈ ℱ, IsGδ A) → IsGδ (closure (⋃₀ ℱ))

/-- Continuum cardinality bound for Hausdorff Lindelöf semitopological groups with `G_δ`-points
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 6.17 (Hausdorff case,
Sanchis--Tkachenko [88]), p. 856; Type A (ZFC)]. Does every Hausdorff Lindelöf semitopological
group of countable pseudocharacter have cardinality at most `2^{ℵ₀}`? -/
def SanchisTkachenkoHausdorffLindelofSemitopGDeltaPointsCardLeC : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → T2Space G → LindelofSpace G → topPseudocharacter G ≤ ℵ₀ →
    #G ≤ Cardinal.continuum.{0}

/-- Continuum cardinality bound for regular Lindelöf semitopological groups with `G_δ`-points
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 6.17 (regular case,
Sanchis--Tkachenko [88]), p. 856; Type A (ZFC)]. Does every regular `T₁` Lindelöf
semitopological group of countable pseudocharacter have cardinality at most `2^{ℵ₀}`? -/
def SanchisTkachenkoRegularLindelofSemitopGDeltaPointsCardLeC : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsSemitopologicalGroup G → RegularSpace G → T1Space G → LindelofSpace G →
    topPseudocharacter G ≤ ℵ₀ → #G ≤ Cardinal.continuum.{0}

/-- Product of feebly bounded subsets in Tychonoff paratopological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 7.4 (Tychonoff case), p. 858;
Type A (ZFC)]. If `B₁ ⊆ G₁` and `B₂ ⊆ G₂` are feebly bounded subsets of Tychonoff
paratopological groups, must `B₁ ×ˢ B₂` be feebly bounded in `G₁ × G₂`? -/
def TkachenkoProductFeeblyBoundedTychonoffParatopGroups : Prop :=
  ∀ (G₁ G₂ : Type) [Group G₁] [TopologicalSpace G₁] [Group G₂] [TopologicalSpace G₂]
    (B₁ : Set G₁) (B₂ : Set G₂),
    IsParatopologicalGroup G₁ → T35Space G₁ → IsParatopologicalGroup G₂ → T35Space G₂ →
    IsFeeblyBounded B₁ → IsFeeblyBounded B₂ → IsFeeblyBounded (B₁ ×ˢ B₂)

/-- Product of feebly bounded subsets in saturated Hausdorff paratopological groups
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 7.4 (saturated case), p. 858;
Type A (ZFC)]. If `B₁ ⊆ G₁` and `B₂ ⊆ G₂` are feebly bounded subsets of saturated Hausdorff
paratopological groups, must `B₁ ×ˢ B₂` be feebly bounded in `G₁ × G₂`? -/
def TkachenkoProductFeeblyBoundedSaturatedParatopGroups : Prop :=
  ∀ (G₁ G₂ : Type) [Group G₁] [TopologicalSpace G₁] [Group G₂] [TopologicalSpace G₂]
    (B₁ : Set G₁) (B₂ : Set G₂),
    IsSaturatedParatopGroup G₁ → T2Space G₁ → IsSaturatedParatopGroup G₂ → T2Space G₂ →
    IsFeeblyBounded B₁ → IsFeeblyBounded B₂ → IsFeeblyBounded (B₁ ×ˢ B₂)

/-- Continuous open homomorphisms do not increase the Hausdorff number
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Sec. 7.2 (Hausdorff number case),
p. 862; Type A (ZFC)]. If `π : G →* H` is a continuous open surjective homomorphism between
Hausdorff paratopological groups, must `Hs(H) ≤ Hs(G)`? -/
def TkachenkoOpenHomomorphismPreservesHausdorffNumber : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H] (π : G →* H),
    IsParatopologicalGroup G → T2Space G → IsParatopologicalGroup H → T2Space H →
    Continuous π → IsOpenMap π → Surjective π → hausdorffNumber H ≤ hausdorffNumber G

/-- Continuous open homomorphisms do not increase the index of regularity
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Sec. 7.2 (index of regularity case),
p. 862; Type A (ZFC)]. If `π : G →* H` is a continuous open surjective homomorphism between
regular `T₁` paratopological groups, must `Ir(H) ≤ Ir(G)`? -/
def TkachenkoOpenHomomorphismPreservesRegularityIndex : Prop :=
  ∀ (G H : Type) [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H] (π : G →* H),
    IsParatopologicalGroup G → RegularSpace G → T1Space G →
    IsParatopologicalGroup H → RegularSpace H → T1Space H →
    Continuous π → IsOpenMap π → Surjective π → regularityIndex H ≤ regularityIndex G

/-- Every Hausdorff first-countable paratopological group is submetrizable
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 8.7 (Arhangel'skii [7,
Problem 3.11]), p. 864; also Gruenhage, Sec. 23, p. 498; Type A (ZFC)]. Does every Hausdorff
(equivalently regular) first-countable paratopological group admit a coarser metrizable
topology? -/
def ArhangelskiiFirstCountableHausdorffParatopGroupSubmetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T2Space G → FirstCountableTopology G → SubmetrizableSpace G

/-- Every Tychonoff first-countable paratopological group is Dieudonné complete
[hart-van-mill-simon-2014-recent-progress-iii, Tkachenko, Problem 8.8 (Arhangel'skii--Tkachenko
[15, Problem 6.9.1]), p. 864; Type A (ZFC)]. Is every Tychonoff first-countable paratopological
group Dieudonné complete? -/
def ArhangelskiiTkachenkoFirstCountableTychonoffParatopDieudonneComplete : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsParatopologicalGroup G → T35Space G → FirstCountableTopology G → IsDieudonneComplete G

end TopologyByExample.OpenProblems.RecentProgress3Part2

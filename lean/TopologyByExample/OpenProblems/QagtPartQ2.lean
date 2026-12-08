/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Open Problems from *Questions and Answers in General Topology* (Part Q, Batch 2)

This module exhaustively formalizes all genuinely open pure-topology problems from 21 articles
in *Questions and Answers in General Topology* (Vols. 31–39, 2013–2021), excluding problems
already formalized in earlier modules of `TopologyByExample.OpenProblems`, problems resolved
since publication (including Clontz–Gruenhage's Corson characterization of proximal compacta,
Hernández-Gutiérrez–Szeptycki's uniform box powers of compact proximal spaces, Almontashery–
Szeptycki's non-normal semi-proximal spaces, Cao–Tomita's Baire Wijsman theorem for hereditarily
Baire metric spaces, and Filippov's counterexample to Michael's `G_δ`-problem), and informal
meta-questions.

Coverage by article:
* Hrušák–Meza-Alcántara (31(2)): universal `F_{σδ}` and analytic ideals, extreme amenability.
* Ben-El-Mechaiekh–Saidi (31(2)): composition and Dugundji approachability of set-valued maps.
* Kalapodi–Tzannes (31(2)): Hausdorff, regular, and normal crowded irresolvable Baire spaces.
* Martínez (32(1)): `ω₁`-Lindelöf `P`-spaces as `D`-spaces.
* Georgiou–Megaritis–Papadopoulos (32(1)): `Z`-compact-open and `Z`-Isbell function-space
  topologies.
* Arhangel'skii–Tokgöz (32(1)): remainders of groups and spaces with `σ`-locally countable bases.
* Nyikos (32(2)): uniform box powers, proximal/semi-proximal spaces, shrinking, Morita `P`-game.
* Tartir (32(2)): nearly metacompact countably compact spaces and relative compactness.
* Protasov–Slobodianiuk (33(2)): large/thick/small group partitions and maximal `κ`-bounded groups.
* Chatyrko–Nyagahakwa (33(2)): Vitali selectors in groups and connected Hausdorff box products.
* Clontz (34(1)): `k`-tactics and `k`-Markov strategies in Gruenhage's compact-point game.
* Tkachuk (35(1)): *Sixteen years of `C_p`-theory* (Eberlein/Gul'ko/Corson/weakly Eberlein
  compacta, monotone monolithity, Collins–Roscoe, Sokolov, `D`-spaces, `π`-bases, compact
  images and condensations, `d`-separability, `ω`-embeddings, Japanese spaces, discrete properties).
* Cao (35(1)): normality, completeness games, Amsterdam properties, and Baire Wijsman hyperspaces.
* Megaritis (35(2)): transfinite dimensional kernels, universality, and `k`-weakly `n`-dim spaces.
* Arhangel'skii (35(2)): coset spaces `G/H`, Dugundji compacta, dimension, and homogeneity.
* Buzyakova–West (36(1)): shift/involution conjugacy on subgroups of `ℝ` and Anderson's conjecture.
* Bella (36(2)): cardinality bounds for `H`-Lindelöf, `H`-closed, and non-regular `T₂` spaces.
* Gutev (38(1)): continuous selections, CWN/PF-normal/reflexive Banach/`C`-space selection theory.
* Kashimoto (39(1)): uniform approximation by locally delta-convex functions on normed spaces.

Auxiliary predicates are declared as `abbrev` so that every `def` corresponds one-to-one with a
curated open problem.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.QagtPartQ2

universe u v

/-! ### Auxiliary Predicates (`abbrev`) -/

/-- A family `I` of subsets of `ℕ` is a proper ideal containing all finite subsets. -/
abbrev IsIdealOnNat (I : Set (Set ℕ)) : Prop :=
  ∅ ∈ I ∧ (∀ A ∈ I, ∀ B : Set ℕ, B ⊆ A → B ∈ I) ∧
  (∀ A ∈ I, ∀ B ∈ I, A ∪ B ∈ I) ∧ (∀ n : ℕ, ({n} : Set ℕ) ∈ I) ∧ univ ∉ I

/-- A subset `X ⊆ ℕ` is `I`-positive if `X ∉ I`. -/
abbrev IsIdealPositive (I : Set (Set ℕ)) (X : Set ℕ) : Prop :=
  X ∉ I

/-- Restriction of an ideal `I` on `ℕ` to a subset `X ⊆ ℕ`. -/
abbrev IdealRestrict (I : Set (Set ℕ)) (X : Set ℕ) : Set (Set X) :=
  {A : Set X | ((Subtype.val : X → ℕ) '' A) ∈ I}

/-- Two ideals on types `α` and `β` are isomorphic via a bijection `e : α ≃ β`. -/
abbrev AreIdealsIsomorphic {α β : Type} (I : Set (Set α)) (J : Set (Set β)) : Prop :=
  ∃ e : α ≃ β, ∀ A : Set α, A ∈ I ↔ e '' A ∈ J

/-- Representation of a family of subsets of `ℕ` as a subset of Cantor space `ℕ → Bool`. -/
abbrev idealAsCantorSet (I : Set (Set ℕ)) : Set (ℕ → Bool) :=
  {f : ℕ → Bool | {n : ℕ | f n = true} ∈ I}

/-- A subset of a topological space is `F_σ` (a countable union of closed sets). -/
abbrev IsFSigmaSet {X : Type u} [TopologicalSpace X] (S : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ S = ⋃ n, F n

/-- A subset of a topological space is `F_{σδ}` (a countable intersection of `F_σ` sets). -/
abbrev IsFSigmaDeltaSet {X : Type u} [TopologicalSpace X] (S : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsFSigmaSet (F n)) ∧ S = ⋂ n, F n

/-- A subset of a topological space is analytic (empty or a continuous image of Baire space). -/
abbrev IsAnalyticSet {X : Type u} [TopologicalSpace X] (S : Set X) : Prop :=
  S = ∅ ∨ ∃ f : (ℕ → ℕ) → X, Continuous f ∧ range f = S

/-- An `ℕ`-valued submeasure on finite subsets of `ℕ`. -/
abbrev IsNatSubmeasure (ρ : Finset ℕ → ℕ) : Prop :=
  ρ ∅ = 0 ∧ (∀ A B : Finset ℕ, A ⊆ B → ρ A ≤ ρ B) ∧
  (∀ A B : Finset ℕ, ρ (A ∪ B) ≤ ρ A + ρ B)

/-- The Fraïssé-universal `ℕ`-valued submeasure on finite subsets of `ℕ` (universal and
ultrahomogeneous for finite `ℕ`-valued submeasures). -/
abbrev IsFraisseUniversalNatSubmeasure (ρ : Finset ℕ → ℕ) : Prop :=
  IsNatSubmeasure ρ ∧
  (∀ (n : ℕ) (φ : Finset (Fin n) → ℕ),
    φ ∅ = 0 → (∀ A B, A ⊆ B → φ A ≤ φ B) → (∀ A B, φ (A ∪ B) ≤ φ A + φ B) →
    ∃ e : Fin n ↪ ℕ, ∀ (A : Finset (Fin n)) (B : Finset ℕ),
      (B : Set ℕ) = e '' (A : Set (Fin n)) → ρ B = φ A) ∧
  (∀ (n : ℕ) (e₁ e₂ : Fin n ↪ ℕ),
    (∀ (A : Finset (Fin n)) (B₁ B₂ : Finset ℕ),
      (B₁ : Set ℕ) = e₁ '' (A : Set (Fin n)) →
      (B₂ : Set ℕ) = e₂ '' (A : Set (Fin n)) → ρ B₁ = ρ B₂) →
    ∃ σ : Equiv.Perm ℕ,
      (∀ F G : Finset ℕ, (G : Set ℕ) = σ '' (F : Set ℕ) → ρ G = ρ F) ∧
      ∀ i : Fin n, σ (e₁ i) = e₂ i)

/-- The automorphism group of an `ℕ`-valued submeasure `ρ` on finite subsets of `ℕ`. -/
abbrev SubmeasureAutGroup (ρ : Finset ℕ → ℕ) : Type :=
  {σ : Equiv.Perm ℕ // ∀ F G : Finset ℕ, (G : Set ℕ) = σ '' (F : Set ℕ) → ρ G = ρ F}

/-- Pointwise convergence topology on `SubmeasureAutGroup ρ` induced from `ℕ → ℕ`. -/
abbrev submeasureAutTopology (ρ : Finset ℕ → ℕ) : TopologicalSpace (SubmeasureAutGroup ρ) :=
  TopologicalSpace.induced (fun σ : SubmeasureAutGroup ρ => (σ.val : ℕ → ℕ)) inferInstance

/-- Entourage thickening `U[A]` of a set `A` by an entourage `U`. -/
abbrev entourageBall {X : Type u} (U : Set (X × X)) (A : Set X) : Set X :=
  {y : X | ∃ x ∈ A, (x, y) ∈ U}

/-- A set-valued map `Φ : X → Set Y` between uniform spaces is uniformly upper semicontinuous. -/
abbrev IsUniformUsc {X Y : Type u} [UniformSpace X] [UniformSpace Y] (Φ : X → Set Y) : Prop :=
  ∀ (x : X) (V : Set (Y × Y)), V ∈ uniformity Y →
    ∃ U ∈ uniformity X, ∀ x' : X, (x, x') ∈ U → Φ x' ⊆ entourageBall V (Φ x)

/-- A set-valued map `Φ : X → Set Y` between uniform spaces is approachable if it admits
continuous `(U, V)`-approximative selections for all entourages `U, V`. -/
abbrev IsApproachableMulti {X Y : Type u} [UniformSpace X] [UniformSpace Y]
    (Φ : X → Set Y) : Prop :=
  ∀ (U : Set (X × X)) (V : Set (Y × Y)), U ∈ uniformity X → V ∈ uniformity Y →
    ∃ s : X → Y, Continuous s ∧ ∀ x : X, ∃ x' : X, (x, x') ∈ U ∧ s x ∈ entourageBall V (Φ x')

/-- A set-valued map `Φ : X → Set Y` is upper semicontinuous (u.s.c.). -/
abbrev IsUscMulti {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (Φ : X → Set Y) : Prop :=
  ∀ U : Set Y, IsOpen U → IsOpen {x : X | Φ x ⊆ U}

/-- A set-valued map `Φ : X → Set Y` is lower semicontinuous (l.s.c.). -/
abbrev IsLowerSemicontinuousMulti {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (Φ : X → Set Y) : Prop :=
  ∀ V : Set Y, IsOpen V → IsOpen {x : X | (Φ x ∩ V).Nonempty}

/-- Standard `n`-simplex `Δ^n ⊆ ℝ^{n+1}`. -/
abbrev StdSimplex (n : ℕ) : Type :=
  {t : Fin (n + 1) → ℝ // (∀ i, 0 ≤ t i) ∧ Finset.univ.sum t = 1}

/-- Boundary `∂Δ^n` of the standard `n`-simplex. -/
abbrev StdSimplexBoundary (n : ℕ) : Set (StdSimplex n) :=
  {t : StdSimplex n | ∃ i : Fin (n + 1), t.val i = 0}

/-- A subset `A ⊆ Y` is infinitely proximally connected (`PC_Y^∞`) in `Y`. -/
abbrev IsInfinitelyProximallyConnected {Y : Type u} [TopologicalSpace Y] (A : Set Y) : Prop :=
  ∀ V : Set Y, IsOpen V → A ⊆ V →
    ∃ W : Set Y, IsOpen W ∧ A ⊆ W ∧ W ⊆ V ∧
      ∀ (n : ℕ) (f : StdSimplexBoundary n → Y), Continuous f → (∀ x, f x ∈ W) →
        ∃ g : StdSimplex n → Y, Continuous g ∧ (∀ x, g x ∈ V) ∧
          ∀ x : StdSimplexBoundary n, g x.val = f x

/-- Geometric realization of an abstract simplicial complex `(V, K)` as a subset of `V → ℝ`. -/
abbrev SimplicialRealization (V : Type) (K : Set (Finset V)) : Type :=
  {t : V → ℝ // (∀ v, 0 ≤ t v) ∧
    ∃ σ ∈ K, (∀ v, t v ≠ 0 → v ∈ σ) ∧ σ.sum t = 1}

/-- Whitehead (weak) topology on the geometric realization of a simplicial complex `(V, K)`. -/
abbrev whiteheadTopology (V : Type) (K : Set (Finset V)) :
    TopologicalSpace (SimplicialRealization V K) :=
  TopologicalSpace.generateFrom
    {U : Set (SimplicialRealization V K) |
      ∀ σ ∈ K,
        let face : Set (SimplicialRealization V K) := {t | ∀ v, t.val v ≠ 0 → v ∈ σ}
        IsOpen ((Subtype.val : face → SimplicialRealization V K) ⁻¹' U)}

/-- A space `P` is a locally finite polyhedron (triangulable by a locally finite complex). -/
abbrev IsLocallyFinitePolyhedron (P : Type) [TopologicalSpace P] : Prop :=
  ∃ (V : Type) (K : Set (Finset V)),
    (∀ σ ∈ K, σ.Nonempty ∧ ∀ τ : Finset V, τ.Nonempty → τ ⊆ σ → τ ∈ K) ∧
    (∀ v : V, {σ ∈ K | v ∈ σ}.Finite) ∧
    Nonempty (@Homeomorph P (SimplicialRealization V K) _ (whiteheadTopology V K))

/-- A space `X` is crowded if it has no isolated points. -/
abbrev IsCrowdedSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ¬ IsOpen ({x} : Set X)

/-- The family `𝒪_Z(Y)` of `Z`-open subsets of `Y`. -/
abbrev zOpenSets (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] : Set (Set Y) :=
  {W : Set Y | ∃ (f : C(Y, Z)) (U : Set Z), IsOpen U ∧ W = (f : Y → Z) ⁻¹' U}

/-- A subset `K ⊆ Y` is `Z`-compact if every `𝒪_Z(Y)`-cover of `K` has a finite subcover. -/
abbrev IsZCompact {Y : Type} [TopologicalSpace Y] (Z : Type) [TopologicalSpace Z]
    (K : Set Y) : Prop :=
  ∀ 𝒰 : Set (Set Y), (∀ U ∈ 𝒰, U ∈ zOpenSets Y Z) → K ⊆ ⋃₀ 𝒰 →
    ∃ F : Finset (Set Y), (∀ U ∈ F, U ∈ 𝒰) ∧ K ⊆ ⋃ U ∈ F, U

/-- The `Z`-compact-open topology `t_co^Z` on `C(Y, Z)`. -/
abbrev zCompactOpenTopology (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] :
    TopologicalSpace C(Y, Z) :=
  TopologicalSpace.generateFrom
    {S : Set C(Y, Z) | ∃ (K : Set Y) (U : Set Z),
      IsZCompact Z K ∧ IsOpen U ∧ S = {f : C(Y, Z) | (f : Y → Z) '' K ⊆ U}}

/-- A subfamily `H ⊆ 𝒪_Z(Y)` is Scott-open in `𝒪_Z(Y)`. -/
abbrev IsZScottOpen (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z]
    (H : Set (Set Y)) : Prop :=
  (∀ W ∈ H, W ∈ zOpenSets Y Z) ∧
  (∀ W₁ W₂ : Set Y, W₁ ∈ H → W₂ ∈ zOpenSets Y Z → W₁ ⊆ W₂ → W₂ ∈ H) ∧
  ∀ 𝒰 : Set (Set Y), (∀ W ∈ 𝒰, W ∈ zOpenSets Y Z) → ⋃₀ 𝒰 ∈ H →
    ∃ F : Finset (Set Y), (∀ W ∈ F, W ∈ 𝒰) ∧ (⋃ W ∈ F, W) ∈ H

/-- The `Z`-Isbell topology `t_1^Z` on `C(Y, Z)`. -/
abbrev zIsbellTopology (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] :
    TopologicalSpace C(Y, Z) :=
  TopologicalSpace.generateFrom
    {S : Set C(Y, Z) | ∃ (H : Set (Set Y)) (U : Set Z),
      IsZScottOpen Y Z H ∧ IsOpen U ∧ S = {f : C(Y, Z) | (f : Y → Z) ⁻¹' U ∈ H}}

/-- The standard Isbell topology `t_Is` on `C(Y, Z)`. -/
abbrev stdIsbellTopology (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] :
    TopologicalSpace C(Y, Z) :=
  TopologicalSpace.generateFrom
    {S : Set C(Y, Z) | ∃ (H : Set (Set Y)) (U : Set Z),
      (∀ W ∈ H, IsOpen W) ∧
      (∀ W₁ W₂ : Set Y, W₁ ∈ H → IsOpen W₂ → W₁ ⊆ W₂ → W₂ ∈ H) ∧
      (∀ 𝒰 : Set (Set Y), (∀ W ∈ 𝒰, IsOpen W) → ⋃₀ 𝒰 ∈ H →
        ∃ F : Finset (Set Y), (∀ W ∈ F, W ∈ 𝒰) ∧ (⋃ W ∈ F, W) ∈ H) ∧
      IsOpen U ∧ S = {f : C(Y, Z) | (f : Y → Z) ⁻¹' U ∈ H}}

/-- A space `Y` is `Z`-corecompact if every `y ∈ U ∈ 𝒪_Z(Y)` has a `Z`-way-below `V ∈ 𝒪_Z(Y)`. -/
abbrev IsZCoreCompact (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] : Prop :=
  ∀ (y : Y) (U : Set Y), U ∈ zOpenSets Y Z → y ∈ U →
    ∃ V ∈ zOpenSets Y Z, y ∈ V ∧ V ⊆ U ∧
      ∀ 𝒰 : Set (Set Y), (∀ W ∈ 𝒰, W ∈ zOpenSets Y Z) → U ⊆ ⋃₀ 𝒰 →
        ∃ F : Finset (Set Y), (∀ W ∈ F, W ∈ 𝒰) ∧ V ⊆ ⋃ W ∈ F, W

/-- `Y` is a remainder of `X` in some Hausdorff compactification of `X`. -/
abbrev IsCompactificationRemainder (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] :
    Prop :=
  ∃ (K : Type u) (_ : TopologicalSpace K) (e : X → K),
    CompactSpace K ∧ T2Space K ∧ IsEmbedding e ∧ Dense (range e) ∧
    Nonempty (Y ≃ₜ ((range e)ᶜ : Set K))

/-- A space `X` is nowhere locally compact if no point has a compact closed neighborhood. -/
abbrev IsNowhereLocallyCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ¬ ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ IsCompact (closure U)

/-- A Tychonoff space is a paracompact `p`-space iff it admits a perfect map onto a metric space. -/
abbrev IsParacompactPSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ (M : Type u) (_ : TopologicalSpace M) (f : X → M),
    MetrizableSpace M ∧ IsPerfectMap f

/-- A space `X` is `σ`-para-Lindelöf if every open cover has a `σ`-locally countable open
refinement. -/
abbrev IsSigmaParaLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (ι : ℕ → Type u) (V : ∀ n, ι n → Set X),
      (∀ n, IsLocallyCountable (V n) ∧ ∀ i, IsOpen (V n i) ∧ ∃ U ∈ 𝒰, V n i ⊆ U) ∧
      ⋃ n, ⋃ i, V n i = univ

/-- A space `X` has a `σ`-locally countable base. -/
abbrev HasSigmaLocallyCountableBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ι : ℕ → Type u) (B : ∀ n, ι n → Set X),
    (∀ n, IsLocallyCountable (B n)) ∧ IsTopologicalBasis (⋃ n, range (B n))

/-- A Tychonoff space `X` is an Arhangel'skii `p`-space. -/
abbrev IsArhangelskiiPSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ 𝒰 : ℕ → Set (Set (StoneCech X)),
    (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ range (stoneCechUnit : X → StoneCech X) ⊆ ⋃₀ 𝒰 n) ∧
    ∀ x : X, ⋂ n, starPoint (stoneCechUnit x) (𝒰 n) ⊆ range (stoneCechUnit : X → StoneCech X)

/-- Uniform box power topology on `ℕ → X` induced by a uniformity on `X`. -/
abbrev uniformBoxPowerTopology (X : Type u) [UniformSpace X] : TopologicalSpace (ℕ → X) :=
  TopologicalSpace.generateFrom
    {S : Set (ℕ → X) | ∀ x ∈ S, ∃ D ∈ uniformity X,
      ∀ y : ℕ → X, (∀ n : ℕ, (x n, y n) ∈ D) → y ∈ S}

/-- Player A has a winning strategy in Bell's proximal game on a uniform space `X`. -/
abbrev ProximalPlayerAWins (X : Type u) [UniformSpace X] : Prop :=
  ∃ σ : (n : ℕ) → (Fin n → X) → Set (X × X),
    (∀ n f, σ n f ∈ uniformity X) ∧
    ∀ x : ℕ → X,
      (∀ n, (x n, x (n + 1)) ∈ σ (n + 1) (fun i => x i.val)) →
      (⋂ n : ℕ, {y : X | (x n, y) ∈ σ n (fun i => x i.val)}) = ∅ ∨
      ∃ p : X, Tendsto x atTop (𝓝 p)

/-- Player B has a winning strategy in Bell's proximal game on a uniform space `X`. -/
abbrev ProximalPlayerBWins (X : Type u) [UniformSpace X] : Prop :=
  ∃ τ : (n : ℕ) → (Fin (n + 1) → Set (X × X)) → X,
    ∀ D : ℕ → Set (X × X), (∀ n, D n ∈ uniformity X) →
      let x : ℕ → X := fun n => τ n (fun i => D i.val)
      (∀ n, (x n, x (n + 1)) ∈ D (n + 1)) ∧
      (⋂ n : ℕ, {y : X | (x n, y) ∈ D n}).Nonempty ∧
      ∀ p : X, ¬ Tendsto x atTop (𝓝 p)

/-- A separated uniform space `X` is proximal if Player A wins the proximal game. -/
abbrev IsProximalUniformSpace (X : Type u) [UniformSpace X] : Prop :=
  T2Space X ∧ ProximalPlayerAWins X

/-- A separated uniform space `X` is semi-proximal if Player B has no winning strategy. -/
abbrev IsSemiProximalUniformSpace (X : Type u) [UniformSpace X] : Prop :=
  T2Space X ∧ ¬ ProximalPlayerBWins X

/-- A topological space `X` is proximal if it admits a compatible proximal uniformity. -/
abbrev IsProximalSpace (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ u : UniformSpace X, u.toTopologicalSpace = t ∧ @IsProximalUniformSpace X u

/-- A topological space `X` is semi-proximal if it admits a compatible semi-proximal uniformity. -/
abbrev IsSemiProximalSpace (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ u : UniformSpace X, u.toTopologicalSpace = t ∧ @IsSemiProximalUniformSpace X u

/-- A space `X` is submetrizable if it admits a coarser metrizable topology. -/
abbrev IsSubmetrizable (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ t' : TopologicalSpace X, t ≤ t' ∧ @MetrizableSpace X t'

/-- A space `X` is shrinking if every indexed open cover admits a closed shrinking. -/
abbrev IsShrinkingSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type u) (U : ι → Set X), (∀ i, IsOpen (U i)) → ⋃ i, U i = univ →
    ∃ V : ι → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ U i) ∧ ⋃ i, V i = univ

/-- A space `X` is weak shrinking if every well-ordered ascending open cover has a shrinking. -/
abbrev IsWeakShrinkingSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type u) (_ : LinearOrder ι) (_ : WellFoundedLT ι) (U : ι → Set X),
    Monotone U → (∀ i, IsOpen (U i)) → ⋃ i, U i = univ →
    ∃ V : ι → Set X, (∀ i, IsOpen (V i) ∧ closure (V i) ⊆ U i) ∧ ⋃ i, V i = univ

/-- A space `X` is a Gruenhage `W`-space (Player 1 has a winning strategy at every point). -/
abbrev IsGruenhageWSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ p : X, ∃ σ : (n : ℕ) → (Fin n → X) → Set X,
    (∀ n f, IsOpen (σ n f) ∧ p ∈ σ n f) ∧
    ∀ x : ℕ → X, (∀ n, x n ∈ σ n (fun i => x i.val)) → Tendsto x atTop (𝓝 p)

/-- A space `X` is a Gruenhage `w`-space (Player 2 has no winning strategy at any point). -/
abbrev IsGruenhageSmallWSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ p : X, ¬ ∃ τ : (n : ℕ) → (Fin (n + 1) → Set X) → X,
    ∀ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ p ∈ V n) →
      let x : ℕ → X := fun n => τ n (fun i => V i.val)
      (∀ n, x n ∈ V n) ∧ ¬ Tendsto x atTop (𝓝 p)

/-- Player 1 has a winning strategy in the Morita `P`-space game on `X`. -/
abbrev MoritaPGamePlayer1Wins (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ σ : (n : ℕ) → (Fin n → Set X) → Set X,
    ∀ U : ℕ → Set X,
      let F : ℕ → Set X := fun n => σ n (fun i => U i.val)
      (∀ n, IsClosed (F n)) ∧ Antitone F ∧
      ((∀ n, IsOpen (U n) ∧ F n ⊆ U n) → (⋂ n, F n = ∅) ∧ (⋂ n, U n).Nonempty)

/-- Player 2 has a winning strategy in the Morita `P`-space game on `X`. -/
abbrev MoritaPGamePlayer2Wins (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ τ : (n : ℕ) → (Fin (n + 1) → Set X) → Set X,
    ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → Antitone F →
      let U : ℕ → Set X := fun n => τ n (fun i => F i.val)
      (∀ n, IsOpen (U n) ∧ F n ⊆ U n) ∧ ((⋂ n, F n).Nonempty ∨ ⋂ n, U n = ∅)

/-- `X` is nearly metacompact on a fixed dense subset `D`. -/
abbrev IsNearlyMetacompactOn (X : Type u) [TopologicalSpace X] (D : Set X) : Prop :=
  Dense D ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ x ∈ D, {V ∈ 𝒱 | x ∈ V}.Finite

/-- `X` is nearly metacompact (each open cover has a refinement point-finite on some dense set). -/
abbrev IsNearlyMetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (D : Set X) (𝒱 : Set (Set X)), Dense D ∧
      (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ x ∈ D, {V ∈ 𝒱 | x ∈ V}.Finite

/-- `X` is nearly meta-Lindelöf on a fixed dense subset `D`. -/
abbrev IsNearlyMetaLindelofOn (X : Type u) [TopologicalSpace X] (D : Set X) : Prop :=
  Dense D ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ x ∈ D, {V ∈ 𝒱 | x ∈ V}.Countable

/-- `X` is nearly meta-Lindelöf. -/
abbrev IsNearlyMetaLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (D : Set X) (𝒱 : Set (Set X)), Dense D ∧
      (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ ∧
      ∀ x ∈ D, {V ∈ 𝒱 | x ∈ V}.Countable

/-- A subspace `Y ⊆ X` is compact in `X` (relative compactness). -/
abbrev IsCompactIn {X : Type u} [TopologicalSpace X] (Y : Set X) : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ F : Finset (Set X), (∀ U ∈ F, U ∈ 𝒰) ∧ Y ⊆ ⋃ U ∈ F, U

/-- A subset `A` of a group `G` is left `κ`-large if `F * A = G` for some `#F < κ`. -/
abbrev IsLeftKappaLarge {G : Type u} [Group G] (κ : Cardinal.{u}) (A : Set G) : Prop :=
  ∃ F : Set G, #F < κ ∧ ⋃ g ∈ F, (fun x => g * x) '' A = univ

/-- A subset `A` of a group `G` is right `κ`-large if `A * F = G` for some `#F < κ`. -/
abbrev IsRightKappaLarge {G : Type u} [Group G] (κ : Cardinal.{u}) (A : Set G) : Prop :=
  ∃ F : Set G, #F < κ ∧ ⋃ g ∈ F, (fun x => x * g) '' A = univ

/-- A subset `A` of a group `G` is two-sided `κ`-thick. -/
abbrev IsTwoSidedKappaThick {G : Type u} [Group G] (κ : Cardinal.{u}) (A : Set G) : Prop :=
  ∀ F : Set G, #F < κ → ∃ a ∈ A, ∀ g ∈ F, ∀ h ∈ F, g * a * h ∈ A

/-- A subset `A` of a group `G` is `κ`-small (both left and right `κ`-small). -/
abbrev IsKappaSmall {G : Type u} [Group G] (κ : Cardinal.{u}) (A : Set G) : Prop :=
  (∀ L : Set G, IsLeftKappaLarge κ L → IsLeftKappaLarge κ (L \ A)) ∧
  (∀ L : Set G, IsRightKappaLarge κ L → IsRightKappaLarge κ (L \ A))

/-- A crowded Hausdorff topology is maximal if every strictly finer topology has an isolated
point. -/
abbrev IsMaximalTopology (X : Type u) [t : TopologicalSpace X] : Prop :=
  T2Space X ∧ IsCrowdedSpace X ∧ ∀ t' : TopologicalSpace X, t' < t → ∃ x : X, @IsOpen X t' {x}

/-- A Vitali `Q`-selector in an additive abelian group `G` for a subgroup `Q`. -/
abbrev IsVitaliSelector {G : Type u} [AddCommGroup G] (Q V : Set G) : Prop :=
  ∀ x : G, ∃! v : G, v ∈ V ∧ x - v ∈ Q

/-- Membership in the semigroup `SV(Q)` of finite nonempty unions of Vitali `Q`-selectors. -/
abbrev InFiniteUnionVitali {G : Type u} [AddCommGroup G] (Q U : Set G) : Prop :=
  ∃ (n : ℕ) (V : Fin (n + 1) → Set G), (∀ i, IsVitaliSelector Q (V i)) ∧ U = ⋃ i, V i

/-- A subset `A ⊆ X` has the Baire property if its symmetric difference with some open set is
meagre. -/
abbrev HasBaireProperty {X : Type u} [TopologicalSpace X] (A : Set X) : Prop :=
  ∃ U : Set X, IsOpen U ∧ IsMeagre ((A \ U) ∪ (U \ A))

/-- The Vitali selector topology `τ(Q)` on `G` whose proper closed sets lie in members of
`SV(Q)`. -/
abbrev vitaliTopology {G : Type u} [AddCommGroup G] (Q : Set G) : TopologicalSpace G :=
  TopologicalSpace.generateFrom
    {U : Set G | U = ∅ ∨ ∃ S : Set G, InFiniteUnionVitali Q S ∧ Uᶜ ⊆ S}

/-- The box product topology on an indexed product `∀ i, X i`. -/
abbrev boxProductTopology {ι : Type u} (X : ι → Type u) [∀ i, TopologicalSpace (X i)] :
    TopologicalSpace (∀ i, X i) :=
  TopologicalSpace.generateFrom
    {S : Set (∀ i, X i) | ∃ U : ∀ i, Set (X i),
      (∀ i, IsOpen (U i)) ∧ S = {f : ∀ i, X i | ∀ i, f i ∈ U i}}

/-- Player `K` has a winning `k`-tactic in Gruenhage's compact-point game `Gru_{K, P}(X)`. -/
abbrev GruenhageCompactPointKTacticWins (X : Type u) [TopologicalSpace X] (k : ℕ) : Prop :=
  ∃ σ : List X → Set X,
    (∀ l : List X, IsCompact (σ l)) ∧
    ∀ p : ℕ → X,
      (∀ n : ℕ, p n ∉ σ (((List.range n).map p).drop (n - k))) →
      ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ {n : ℕ | p n ∈ U}.Finite

/-- Player `K` has a winning `k`-Markov strategy in Gruenhage's compact-point game. -/
abbrev GruenhageCompactPointKMarkovWins (X : Type u) [TopologicalSpace X] (k : ℕ) : Prop :=
  ∃ σ : ℕ → List X → Set X,
    (∀ n l, IsCompact (σ n l)) ∧
    ∀ p : ℕ → X,
      (∀ n : ℕ, p n ∉ σ n (((List.range n).map p).drop (n - k))) →
      ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ {n : ℕ | p n ∈ U}.Finite

/-- A space `X` is `σ`-metacompact if every open cover has a `σ`-point-finite open refinement. -/
abbrev IsSigmaMetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ∀ x : X, {V ∈ 𝒱 n | x ∈ V}.Finite) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- The set `FC(X)` of `G_δ`-points of `X`. -/
abbrev gDeltaPoints (X : Type u) [TopologicalSpace X] : Set X :=
  {x : X | IsGδ ({x} : Set X)}

/-- A Tychonoff space `X` is Čech-complete if it is a `G_δ`-subset of `βX`. -/
abbrev IsCechComplete (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ IsGδ (range (stoneCechUnit : X → StoneCech X))

/-- A space `X` is pseudocomplete (Oxtoby / Aarts–Lutzer). -/
abbrev IsPseudocomplete (X : Type u) [TopologicalSpace X] : Prop :=
  (∀ U : Set X, IsOpen U → U.Nonempty → ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U) ∧
  ∃ B : ℕ → Set (Set X),
    (∀ n, (∀ U ∈ B n, IsOpen U ∧ U.Nonempty) ∧
      ∀ W : Set X, IsOpen W → W.Nonempty → ∃ U ∈ B n, U ⊆ W) ∧
    ∀ U : ℕ → Set X, (∀ n, U n ∈ B n) → (∀ n, closure (U (n + 1)) ⊆ U n) → (⋂ n, U n).Nonempty

/-- A space `X` is weakly splittable (Jardón): every `f : X → ℝ` lies in the closure of some
`σ`-compact subspace of `C_p(X)`. -/
abbrev IsWeaklySplittable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ f : X → ℝ, ∃ S : Set (X → ℝ),
    (∀ g ∈ S, Continuous g) ∧ SigmaCompactSpace S ∧ f ∈ closure S

/-- A compact Hausdorff space is weakly Eberlein compact if it is weakly splittable. -/
abbrev IsWeaklyEberleinCompact (K : Type u) [TopologicalSpace K] : Prop :=
  CompactSpace K ∧ T2Space K ∧ IsWeaklySplittable K

/-- A space `X` is `ω`-monolithic if every countable subset has closure with countable network. -/
abbrev IsOmegaMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, A.Countable → HasCountableNetwork (closure A)

/-- A family `𝒩` is an external network for `A` in `X`. -/
abbrev IsExternalNetwork {X : Type u} [TopologicalSpace X] (A : Set X) (𝒩 : Set (Set X)) : Prop :=
  ∀ x ∈ A, ∀ U : Set X, IsOpen U → x ∈ U → ∃ N ∈ 𝒩, x ∈ N ∧ N ⊆ U

/-- A space `X` is monotonically monolithic (Gruenhage's Theorem 4.26 characterization). -/
abbrev IsMonotonicallyMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ N : Finset X → Set (Set X),
    (∀ F : Finset X, (N F).Countable) ∧
    ∀ A : Set X,
      IsExternalNetwork (closure A) (⋃ F : {F : Finset X // (F : Set X) ⊆ A}, N F.val)

/-- A space `X` is strongly monotonically monolithic. -/
abbrev IsStronglyMonotonicallyMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ N : Finset X → Set (Set X),
    (∀ F : Finset X, (N F).Countable ∧ ∀ U ∈ N F, IsOpen U) ∧
    ∀ A : Set X,
      IsExternalNetwork (closure A) (⋃ F : {F : Finset X // (F : Set X) ⊆ A}, N F.val)

/-- A space `X` is monotonically `ω`-monolithic. -/
abbrev IsMonotonicallyOmegaMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ O : Set X → Set (Set X),
    (∀ A : Set X, A.Countable → (O A).Countable ∧ IsExternalNetwork (closure A) (O A)) ∧
    (∀ A B : Set X, A.Countable → B.Countable → A ⊆ B → O A ⊆ O B) ∧
    (∀ A : ℕ → Set X, Monotone A → (∀ n, (A n).Countable) → O (⋃ n, A n) = ⋃ n, O (A n))

/-- A space `X` is strongly monotonically `ω`-monolithic. -/
abbrev IsStronglyMonotonicallyOmegaMonolithic (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ O : Set X → Set (Set X),
    (∀ A : Set X, A.Countable →
      (O A).Countable ∧ (∀ U ∈ O A, IsOpen U) ∧ IsExternalNetwork (closure A) (O A)) ∧
    (∀ A B : Set X, A.Countable → B.Countable → A ⊆ B → O A ⊆ O B) ∧
    (∀ A : ℕ → Set X, Monotone A → (∀ n, (A n).Countable) → O (⋃ n, A n) = ⋃ n, O (A n))

/-- A space `X` has the Collins–Roscoe property (property `(G)`). -/
abbrev IsCollinsRoscoeSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ G : X → Set (Set X),
    (∀ x, (G x).Countable) ∧
    ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∀ y ∈ V, ∃ P ∈ G y, x ∈ P ∧ P ⊆ U

/-- A Tychonoff space `X` is a Sokolov space. -/
abbrev IsSokolovSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) →
    ∃ r : X → X, Continuous r ∧ (∀ x, r (r x) = r x) ∧
      HasCountableNetwork (range r) ∧ ∀ n, r '' F n ⊆ F n

/-- A Tychonoff space `X` is monotonically Sokolov (Rojas-Hernández–Tkachuk). -/
abbrev IsMonotonicallySokolovSpace (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ (r : Set (Set X) → X → X) (N : Set (Set X) → Set (Set X)),
    (∀ ℱ : Set (Set X), ℱ.Countable → (∀ F ∈ ℱ, IsClosed F) →
      Continuous (r ℱ) ∧ (∀ x, r ℱ (r ℱ x) = r ℱ x) ∧ (∀ F ∈ ℱ, r ℱ '' F ⊆ F) ∧
      (N ℱ).Countable ∧ IsExternalNetwork (range (r ℱ)) (N ℱ)) ∧
    (∀ ℱ₁ ℱ₂ : Set (Set X), ℱ₁.Countable → ℱ₂.Countable →
      (∀ F ∈ ℱ₁, IsClosed F) → (∀ F ∈ ℱ₂, IsClosed F) → ℱ₁ ⊆ ℱ₂ → N ℱ₁ ⊆ N ℱ₂) ∧
    (∀ ℱ : ℕ → Set (Set X), Monotone ℱ →
      (∀ n, (ℱ n).Countable ∧ ∀ F ∈ ℱ n, IsClosed F) → N (⋃ n, ℱ n) = ⋃ n, N (ℱ n))

/-- A Tychonoff space `X` is monotonically retractable (Rojas-Hernández–Tkachuk). -/
abbrev IsMonotonicallyRetractable (X : Type u) [TopologicalSpace X] : Prop :=
  T35Space X ∧ ∃ (r : Set X → X → X) (N : Set X → Set (Set X)),
    (∀ A : Set X, A.Countable →
      Continuous (r A) ∧ (∀ x, r A (r A x) = r A x) ∧ A ⊆ range (r A) ∧
      (N A).Countable ∧ IsExternalNetwork (range (r A)) (N A)) ∧
    (∀ A B : Set X, A.Countable → B.Countable → A ⊆ B → N A ⊆ N B) ∧
    (∀ A : ℕ → Set X, Monotone A → (∀ n, (A n).Countable) → N (⋃ n, A n) = ⋃ n, N (A n))

/-- Iterated pointwise function spaces `C_{p, n}(X)` packaged with their topology. -/
abbrev IteratedCpPair (X : Type u) [TopologicalSpace X] :
    ℕ → Σ Y : Type u, TopologicalSpace Y
  | 0 => ⟨X, inferInstance⟩
  | n + 1 =>
    let P := IteratedCpPair X n
    ⟨@CpSpace P.fst P.snd, @instTopologicalSpaceCpSpace P.fst P.snd⟩

/-- The `ω`-modification (`G_δ`-modification) topology on `X`. -/
abbrev omegaModTopology (X : Type u) [TopologicalSpace X] : TopologicalSpace X :=
  TopologicalSpace.generateFrom {U : Set X | IsGδ U}

/-- A space `X` has a point-countable `π`-base. -/
abbrev HasPointCountablePiBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ P : Set (Set X),
    (∀ U ∈ P, IsOpen U ∧ U.Nonempty) ∧
    (∀ V : Set X, IsOpen V → V.Nonempty → ∃ U ∈ P, U ⊆ V) ∧
    ∀ x : X, {U ∈ P | x ∈ U}.Countable

/-- The `n`-diagonal `Δ_n(X) ⊆ X^n` of tuples with at least two equal coordinates. -/
abbrev nDiagonal (X : Type u) (n : ℕ) : Set (Fin n → X) :=
  {x : Fin n → X | ∃ i j : Fin n, i ≠ j ∧ x i = x j}

/-- A set `A ⊆ X` is concentrated around `B ⊆ X` if `A \ U` is countable for every open `U ⊇ B`. -/
abbrev IsConcentratedAround {X : Type u} [TopologicalSpace X] (A B : Set X) : Prop :=
  ∀ U : Set X, IsOpen U → B ⊆ U → (A \ U).Countable

/-- A space `X` embeds in a `Σ`-product of first-countable spaces. -/
abbrev EmbedsInSigmaProdFirstCountable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ι : Type u) (Y : ι → Type u) (_ : ∀ i, TopologicalSpace (Y i))
    (a : ∀ i, Y i) (e : X → (∀ i, Y i)),
    (∀ i, FirstCountableTopology (Y i)) ∧ IsEmbedding e ∧
    ∀ x : X, {i : ι | e x i ≠ a i}.Countable

/-- A space `X` is a LOTS if its topology is the order topology of some linear order. -/
abbrev IsLots (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X, @OrderTopology X t o.toPreorder

/-- A space `X` is `d`-separable if it has a `σ`-discrete dense subset. -/
abbrev IsDSeparable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ D : ℕ → Set X, (∀ n, IsDiscrete (D n)) ∧ Dense (⋃ n, D n)

/-- The `i`-weight `iw(X)`: least weight of a Tychonoff space onto which `X` condenses. -/
noncomputable abbrev topIWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
    T35Space Y ∧ Continuous f ∧ Bijective f ∧ topWeight Y ≤ κ}

/-- A subset `Z ⊆ Y` is `ω`-embedded in `Y` if every point of `Y` lies in the closure of a
countable subset of `Z`. -/
abbrev IsOmegaEmbedded {Y : Type u} [TopologicalSpace Y] (Z : Set Y) : Prop :=
  ∀ y : Y, ∃ A : Set Y, A ⊆ Z ∧ A.Countable ∧ y ∈ closure A

/-- A space `X` is Japanese if every point has a closure-preserving local open base. -/
abbrev IsJapaneseSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ (ι : Type u) (B : ι → Set X),
    IsClosurePreserving B ∧ (∀ i, IsOpen (B i) ∧ x ∈ B i) ∧
    ∀ U : Set X, IsOpen U → x ∈ U → ∃ i, B i ⊆ U

/-- A subset `F ⊆ X` has a closure-preserving outer open base. -/
abbrev HasClosurePreservingOuterBase {X : Type u} [TopologicalSpace X] (F : Set X) : Prop :=
  ∃ (ι : Type u) (B : ι → Set X),
    IsClosurePreserving B ∧ (∀ i, IsOpen (B i) ∧ F ⊆ B i) ∧
    ∀ U : Set X, IsOpen U → F ⊆ U → ∃ i, B i ⊆ U

/-- A subset `F ⊆ X` has a `σ`-closure-preserving outer open base. -/
abbrev HasSigmaClosurePreservingOuterBase {X : Type u} [TopologicalSpace X] (F : Set X) : Prop :=
  ∃ (ι : ℕ → Type u) (B : ∀ n, ι n → Set X),
    (∀ n, IsClosurePreserving (B n) ∧ ∀ i, IsOpen (B n i) ∧ F ⊆ B n i) ∧
    ∀ U : Set X, IsOpen U → F ⊆ U → ∃ n i, B n i ⊆ U

/-- A space `X` has a `σ`-discrete network. -/
abbrev HasSigmaDiscreteNetwork (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ι : ℕ → Type u) (N : ∀ n, ι n → Set X),
    (∀ n, IsDiscreteFamily (N n)) ∧ IsNetwork (⋃ n, range (N n))

/-- A space `X` is perfect if every closed subset is a `G_δ` set. -/
abbrev IsPerfectTopSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsGδ F

/-- The Wijsman topology `T_W(d)` on `VietorisHyperspace X` for a metric space `(X, d)`. -/
noncomputable abbrev wijsmanTopology (X : Type u) [MetricSpace X] :
    TopologicalSpace (VietorisHyperspace X) :=
  TopologicalSpace.induced
    (fun A : VietorisHyperspace X => fun x : X => sInf ((fun a : X => dist x a) '' A.val))
    inferInstance

/-- A space `X` is strongly Choquet if Player `α` has a winning strategy in the strong Choquet
game. -/
abbrev IsStronglyChoquet (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ σ : (n : ℕ) → (Fin (n + 1) → X × Set X) → Set X,
    ∀ (x : ℕ → X) (U : ℕ → Set X),
      let V : ℕ → Set X := fun n => σ n (fun i => (x i.val, U i.val))
      (∀ n, IsOpen (U n) ∧ x n ∈ U n) → (∀ n, U (n + 1) ⊆ V n) →
      (∀ n, IsOpen (V n) ∧ x n ∈ V n ∧ V n ⊆ U n) ∧ (⋂ n, V n).Nonempty

/-- A space `X` is strongly `α`-favorable if Player `α` has a winning tactic (stationary strategy)
in the strong Choquet game. -/
abbrev IsStronglyAlphaFavorable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ σ : X → Set X → Set X,
    (∀ x U, IsOpen U → x ∈ U → IsOpen (σ x U) ∧ x ∈ σ x U ∧ σ x U ⊆ U) ∧
    ∀ (x : ℕ → X) (U : ℕ → Set X),
      (∀ n, IsOpen (U n) ∧ x n ∈ U n) → (∀ n, U (n + 1) ⊆ σ (x n) (U n)) →
      (⋂ n, σ (x n) (U n)).Nonempty

/-- A regular space `X` is base-compact if it has a base `B` where every centered subfamily has
nonempty intersection of closures. -/
abbrev IsBaseCompact (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ ℱ ⊆ B, ℱ.Nonempty →
      (∀ F : Finset (Set X), (∀ U ∈ F, U ∈ ℱ) → (⋂ U ∈ F, U).Nonempty) →
      (⋂ U ∈ ℱ, closure U).Nonempty

/-- A regular space `X` is subcompact if it has a base `B` where every regular filterbase in `B`
has nonempty intersection. -/
abbrev IsSubcompact (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ ℱ ⊆ B, ℱ.Nonempty → (∀ U ∈ ℱ, U.Nonempty) →
      (∀ U ∈ ℱ, ∀ V ∈ ℱ, ∃ W ∈ ℱ, closure W ⊆ U ∩ V) →
      (⋂ U ∈ ℱ, U).Nonempty

/-- Transfinite small inductive dimension `ind(X) ≤ α` via an ordinal-indexed witness family. -/
abbrev TransfiniteSmallIndLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ R : Ordinal.{0} → Set X → Prop, R (1 + α) univ ∧ (∀ S : Set X, R 0 S → S = ∅) ∧
    ∀ (β : Ordinal.{0}) (S : Set X), 0 < β → R β S →
      ∀ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
          ∃ γ < β, R γ ((S ∩ closure (S ∩ V)) \ V)

/-- Exact transfinite small inductive dimension `ind(X) = α`. -/
abbrev TransfiniteSmallIndEq (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  TransfiniteSmallIndLe α X ∧ (α = 0 → Nonempty X) ∧ ∀ β < α, ¬ TransfiniteSmallIndLe β X

/-- Local transfinite small inductive dimension `ind_x(X) ≤ α`. -/
abbrev TransfiniteSmallIndAtLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] (x : X) : Prop :=
  ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
      (α = 0 → frontier V = ∅) ∧ (0 < α → ∃ β < α, TransfiniteSmallIndLe β (frontier V))

/-- Transfinite dimensional kernel `K(X) = {x | ind_x(X) = α}` for `ind(X) = α`. -/
abbrev dimKernelTransfinite (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Set X :=
  {x : X | TransfiniteSmallIndAtLe α X x ∧ ∀ β < α, ¬ TransfiniteSmallIndAtLe β X x}

/-- Local finite small inductive dimension `ind_x(X) ≤ n`. -/
abbrev SmallIndAtLe : ℕ → ∀ (X : Type u) [TopologicalSpace X], X → Prop
  | 0, X, _, x => ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ frontier V = ∅
  | n + 1, X, _, x => ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ SmallInductiveDimLe n (frontier V)

/-- Exact finite small inductive dimension `ind(X) = n`. -/
abbrev SmallIndEq (n : ℕ) (X : Type u) [TopologicalSpace X] : Prop :=
  SmallInductiveDimLe n X ∧ (n = 0 → Nonempty X) ∧ ∀ m < n, ¬ SmallInductiveDimLe m X

/-- Finite dimensional kernel `K(X) = {x | ind_x(X) = n}` for `ind(X) = n`. -/
abbrev dimKernelNat (n : ℕ) (X : Type u) [TopologicalSpace X] : Set X :=
  {x : X | SmallIndAtLe n X x ∧ ∀ m < n, ¬ SmallIndAtLe m X x}

/-- A space `X` is `k`-weakly `n`-dimensional (Iliadis) if `ind(K^m(X)) = n - m` for `0 ≤ m ≤ k`. -/
abbrev IsKWeaklyNDim (k n : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∃ K : Fin (k + 1) → Set X,
    K 0 = univ ∧
    (∀ i : Fin k,
      K i.succ = (Subtype.val : K i.castSucc → X) '' dimKernelNat (n - i.val) (K i.castSucc)) ∧
    ∀ j : Fin (k + 1), SmallIndEq (n - j.val) (K j)

/-- A compact Hausdorff space is Dugundji if it is an absolute extensor for zero-dimensional
compacta. -/
abbrev IsDugundjiCompact (X : Type) [TopologicalSpace X] : Prop :=
  CompactSpace X ∧ T2Space X ∧
    ∀ (Z : Type) [TopologicalSpace Z], CompactSpace Z → T2Space Z → CoveringDimLe 0 Z →
      ∀ (C : Set Z), IsClosed C → ∀ f : C → X, Continuous f →
        ∃ g : Z → X, Continuous g ∧ ∀ c : C, g c.val = f c

/-- A compact Hausdorff space `Q` is a compact coset space `G / H` of a Hausdorff group `G`. -/
abbrev IsCompactCosetSpace (Q : Type) [TopologicalSpace Q] : Prop :=
  CompactSpace Q ∧ T2Space Q ∧
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (H : Subgroup G) (q : G → Q),
      IsTopologicalGroup G ∧ T2Space G ∧ IsClosed (H : Set G) ∧
      Topology.IsQuotientMap q ∧ ∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H

/-- A Hausdorff space `X` is `H`-Lindelöf (Bella) if every open cover has a countable subfamily
and a finite subfamily whose closures together cover `X`. -/
abbrev IsHLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (𝒱 : Set (Set X)) (𝒲 : Finset (Set X)),
      𝒱 ⊆ 𝒰 ∧ 𝒱.Countable ∧ (∀ W ∈ 𝒲, W ∈ 𝒰) ∧
      (⋃₀ 𝒱) ∪ (⋃ W ∈ 𝒲, closure W) = univ

/-- An open ultrafilter on a topological space `X`. -/
abbrev IsOpenUltrafilter {X : Type u} [TopologicalSpace X] (ℱ : Set (Set X)) : Prop :=
  (∀ U ∈ ℱ, IsOpen U ∧ U.Nonempty) ∧ univ ∈ ℱ ∧
  (∀ U ∈ ℱ, ∀ V ∈ ℱ, U ∩ V ∈ ℱ) ∧
  (∀ U ∈ ℱ, ∀ V : Set X, IsOpen V → U ⊆ V → V ∈ ℱ) ∧
  ∀ U : Set X, IsOpen U → (∀ V ∈ ℱ, (U ∩ V).Nonempty) → U ∈ ℱ

/-- Convergence of an open ultrafilter `ℱ` to a point `x : X`. -/
abbrev OpenUltrafilterConvergesTo {X : Type u} [TopologicalSpace X]
    (ℱ : Set (Set X)) (x : X) : Prop :=
  ∀ U : Set X, IsOpen U → x ∈ U → U ∈ ℱ

/-- A `u`-cover of `X`: an open family meeting every convergent open ultrafilter. -/
abbrev IsUCover {X : Type u} [TopologicalSpace X] (𝒱 : Set (Set X)) : Prop :=
  (∀ V ∈ 𝒱, IsOpen V) ∧
  ∀ (ℱ : Set (Set X)) (x : X),
    IsOpenUltrafilter ℱ → OpenUltrafilterConvergesTo ℱ x → ∃ V ∈ 𝒱, V ∈ ℱ

/-- The closed pseudocharacter `ψ_c(X)` of a Hausdorff space `X`. -/
noncomputable abbrev topClosedPseudocharacter (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  ⨆ x : X, sInf {κ : Cardinal.{u} | ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U ∧ x ∈ U) ∧ (⋂ U ∈ 𝒰, closure U) = {x} ∧ #𝒰 = κ}

/-- A space `X` is almost hereditarily Lindelöf if every open family has a countable subfamily
whose closures cover its union. -/
abbrev IsAlmostHereditarilyLindelof (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) →
    ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒰 ⊆ ⋃ V ∈ 𝒱, closure V

/-- A `c`-free sequence (Bella) in a topological space `X`. -/
abbrev IsCFreeSequence {X : Type u} [TopologicalSpace X] {ι : Type u} [LinearOrder ι]
    (x : ι → X) : Prop :=
  ∀ α : ι, ∃ 𝒰 : Set (Set X),
    (∀ U ∈ 𝒰, IsOpen U) ∧ (∀ β < α, x β ∈ ⋃₀ 𝒰) ∧
    ∀ U ∈ 𝒰, ∀ β : ι, α ≤ β → x β ∉ closure U

/-- The `c`-free sequence number `F_c(X)`. -/
noncomputable abbrev topCFreeSequenceNumber (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sSup {κ : Cardinal.{u} | ∃ (ι : Type u) (_ : LinearOrder ι) (_ : WellFoundedLT ι)
    (x : ι → X), #ι = κ ∧ IsCFreeSequence x}

/-- The linear Lindelöf degree `lL(X)`. -/
noncomputable abbrev topLinearLindelofDegree (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∀ (ι : Type u) (_ : LinearOrder ι) (_ : WellFoundedLT ι)
    (U : ι → Set X), Monotone U → (∀ i, IsOpen (U i)) → ⋃ i, U i = univ →
      ∃ J : Set ι, #J ≤ κ ∧ ⋃ i ∈ J, U i = univ}

/-- A real vector space subset `S` is convex. -/
abbrev IsRealConvex {Y : Type u} [AddCommGroup Y] [Module ℝ Y] (S : Set Y) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → t • x + (1 - t) • y ∈ S

/-- A real vector space `Y` is infinite-dimensional. -/
abbrev IsInfiniteDimRealSpace (Y : Type u) [AddCommGroup Y] [Module ℝ Y] : Prop :=
  ∀ F : Finset Y, ∃ y : Y, ∀ c : F → ℝ, y ≠ Finset.univ.sum (fun v : F => c v • v.val)

/-- A Hausdorff space `X` is PF-normal if every point-finite open cover has a locally finite open
refinement. -/
abbrev IsPfNormal (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    (∀ x : X, {U ∈ 𝒰 | x ∈ U}.Finite) →
    ∃ (ι : Type u) (V : ι → Set X),
      LocallyFinite V ∧ (∀ i, IsOpen (V i) ∧ ∃ U ∈ 𝒰, V i ⊆ U) ∧ ⋃ i, V i = univ

/-- Lower semicontinuity of a real-valued function `η : X → ℝ`. -/
abbrev IsLowerSemicontinuousReal {X : Type u} [TopologicalSpace X] (η : X → ℝ) : Prop :=
  ∀ r : ℝ, IsOpen {x : X | r < η x}

/-- A Banach space `E` is reflexive (Šmulian's characterization: every decreasing sequence of
nonempty closed bounded convex subsets has nonempty intersection). -/
abbrev IsReflexiveBanach (E : Type u) [NormedAddCommGroup E] [NormedSpace ℝ E] : Prop :=
  CompleteSpace E ∧ ∀ F : ℕ → Set E, Antitone F →
    (∀ n, (F n).Nonempty ∧ IsClosed (F n) ∧ IsRealConvex (F n) ∧
      ∃ R : ℝ, ∀ y ∈ F n, ‖y‖ ≤ R) →
    (⋂ n, F n).Nonempty

/-- An open cover `𝒰` is a weak `θ`-cover of `X`. -/
abbrev IsWeakThetaCover {X : Type u} [TopologicalSpace X] (𝒰 : Set (Set X)) : Prop :=
  (∀ U ∈ 𝒰, IsOpen U) ∧ ⋃₀ 𝒰 = univ ∧
  ∃ V : ℕ → Set (Set X), (⋃ n, V n = 𝒰) ∧
    ∀ x : X, ∃ n : ℕ, {U ∈ V n | x ∈ U}.Nonempty ∧ {U ∈ V n | x ∈ U}.Finite

/-- Relative covering dimension `dim_X(Z) ≤ m`: every closed subset of `X` inside `Z` has
`dim ≤ m`. -/
abbrev RelDimLe (m : ℕ) {X : Type u} [TopologicalSpace X] (Z : Set X) : Prop :=
  ∀ S : Set X, IsClosed S → S ⊆ Z → CoveringDimLe m S

/-- Closed Euclidean `k`-ball `B^k ⊆ ℝ^k`. -/
abbrev EuclideanBall (k : ℕ) : Type :=
  {x : Fin k → ℝ // Finset.univ.sum (fun i => (x i) ^ 2) ≤ 1}

/-- Unit Euclidean `k`-sphere `S^k = ∂B^{k+1}`. -/
abbrev EuclideanSphere (k : ℕ) : Set (EuclideanBall (k + 1)) :=
  {x : EuclideanBall (k + 1) | Finset.univ.sum (fun i => (x.val i) ^ 2) = 1}

/-- A subset `S ⊆ Y` is `C^n` (homotopically `n`-connected). -/
abbrev IsConnectedDim (n : ℕ) {Y : Type u} [TopologicalSpace Y] (S : Set Y) : Prop :=
  S.Nonempty ∧ ∀ k ≤ n, ∀ g : EuclideanSphere k → Y, Continuous g → (∀ p, g p ∈ S) →
    ∃ h : EuclideanBall (k + 1) → Y, Continuous h ∧ (∀ p, h p ∈ S) ∧
      ∀ p : EuclideanSphere k, h p.val = g p

/-- A subset `S ⊆ Y` is `C^ω` (aspherical). -/
abbrev IsAsphericalSet {Y : Type u} [TopologicalSpace Y] (S : Set Y) : Prop :=
  ∀ n : ℕ, IsConnectedDim n S

/-- A family `𝒮` of subsets of `Y` is `equi-LC^n`. -/
abbrev IsEquiLCn (n : ℕ) {Y : Type u} [TopologicalSpace Y] (𝒮 : Set (Set Y)) : Prop :=
  (∀ S ∈ 𝒮, S.Nonempty) ∧
  ∀ (y : Y) (U : Set Y), IsOpen U → y ∈ U →
    ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ V ⊆ U ∧
      ∀ S ∈ 𝒮, ∀ k ≤ n, ∀ g : EuclideanSphere k → Y,
        Continuous g → (∀ p, g p ∈ V ∩ S) →
        ∃ h : EuclideanBall (k + 1) → Y, Continuous h ∧ (∀ p, h p ∈ U ∩ S) ∧
          ∀ p : EuclideanSphere k, h p.val = g p

/-- A family `𝒮` of subsets of a metric space `Y` is uniformly `equi-LC^n`. -/
abbrev IsUniformlyEquiLCn (n : ℕ) {Y : Type u} [MetricSpace Y] (𝒮 : Set (Set Y)) : Prop :=
  (∀ S ∈ 𝒮, S.Nonempty) ∧
  ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ S ∈ 𝒮, ∀ k ≤ n, ∀ g : EuclideanSphere k → Y,
      Continuous g → (∀ p, g p ∈ S) → (∀ p q, dist (g p) (g q) < δ) →
      ∃ h : EuclideanBall (k + 1) → Y, Continuous h ∧ (∀ p, h p ∈ S) ∧
        (∀ p q, dist (h p) (h q) < ε) ∧ ∀ p : EuclideanSphere k, h p.val = g p

/-- A family `𝒮` of subsets of a metric space `Y` is uniformly `equi-LC^ω`. -/
abbrev IsUniformlyEquiLCOmega {Y : Type u} [MetricSpace Y] (𝒮 : Set (Set Y)) : Prop :=
  (∀ S ∈ 𝒮, S.Nonempty) ∧
  ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ S ∈ 𝒮, ∀ (k : ℕ) (g : EuclideanSphere k → Y),
      Continuous g → (∀ p, g p ∈ S) → (∀ p q, dist (g p) (g q) < δ) →
      ∃ h : EuclideanBall (k + 1) → Y, Continuous h ∧ (∀ p, h p ∈ S) ∧
        (∀ p q, dist (h p) (h q) < ε) ∧ ∀ p : EuclideanSphere k, h p.val = g p

/-- A metrizable space `Y` is an ANR (absolute neighborhood retract for metric spaces). -/
abbrev IsAnrMetric (Y : Type) [TopologicalSpace Y] : Prop :=
  MetrizableSpace Y ∧ ∀ (E : Type) [MetricSpace E] (e : Y → E), IsClosedEmbedding e →
    ∃ (U : Set E) (r : E → Y),
      IsOpen U ∧ range e ⊆ U ∧ Continuous (fun u : U => r u.val) ∧ ∀ y : Y, r (e y) = y

/-- A metrizable space `S` is an AE (absolute extensor for metrizable spaces). -/
abbrev IsAeMetric (S : Type) [TopologicalSpace S] : Prop :=
  MetrizableSpace S ∧ ∀ (M : Type) [MetricSpace M] (A : Set M) (g : A → S),
    IsClosed A → Continuous g → ∃ f : M → S, Continuous f ∧ ∀ a : A, f a.val = g a

/-- A family `𝒮` of subsets of a metric space `Y` is uniformly `equi-LAE` (Pixley). -/
abbrev IsUniformlyEquiLae {Y : Type} [MetricSpace Y] (𝒮 : Set (Set Y)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ S ∈ 𝒮, ∀ (M : Type) [MetricSpace M] (A : Set M) (g : A → Y),
      IsClosed A → Continuous g → (∀ a, g a ∈ S) → (∀ a b, dist (g a) (g b) < δ) →
      ∃ f : M → Y, Continuous f ∧ (∀ x, f x ∈ S) ∧
        (∀ x y, dist (f x) (f y) < ε) ∧ ∀ a : A, f a.val = g a

/-- A family `𝒮` of subsets of a metric space `Y` is uniformly `equi-(L)` (Pixley–Lefschetz). -/
abbrev IsUniformlyEquiL {Y : Type} [MetricSpace Y] (𝒮 : Set (Set Y)) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ S ∈ 𝒮, ∀ (V : Type) (Spx K : Set (Finset V)),
      (∀ σ ∈ Spx, σ.Nonempty ∧ ∀ τ : Finset V, τ.Nonempty → τ ⊆ σ → τ ∈ Spx) →
      K ⊆ Spx → (∀ σ ∈ K, ∀ τ : Finset V, τ.Nonempty → τ ⊆ σ → τ ∈ K) →
      (∀ v : V, {v} ∈ Spx → {v} ∈ K) →
      let subK : Set (SimplicialRealization V Spx) :=
        {t | ∃ τ ∈ K, (∀ v, t.val v ≠ 0 → v ∈ τ) ∧ τ.sum t.val = 1}
      ∀ g : subK → Y,
        @Continuous subK Y
          (@instTopologicalSpaceSubtype _ (· ∈ subK) (whiteheadTopology V Spx)) _ g →
        (∀ x, g x ∈ S) →
        (∀ σ ∈ Spx, ∀ x y : subK,
          (∀ v, x.val.val v ≠ 0 → v ∈ σ) → (∀ v, y.val.val v ≠ 0 → v ∈ σ) →
          dist (g x) (g y) < δ) →
        ∃ f : SimplicialRealization V Spx → Y,
          @Continuous _ Y (whiteheadTopology V Spx) _ f ∧ (∀ x, f x ∈ S) ∧
          (∀ x : subK, f x.val = g x) ∧
          ∀ σ ∈ Spx, ∀ x y : SimplicialRealization V Spx,
            (∀ v, x.val v ≠ 0 → v ∈ σ) → (∀ v, y.val v ≠ 0 → v ∈ σ) →
            dist (f x) (f y) < ε

/-- A set-valued map `Φ : X → Set Y` has the selection neighborhood extension property (SNEP). -/
abbrev HasSnep {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] (Φ : X → Set Y) : Prop :=
  ∀ (A : Set X) (g : A → Y), IsClosed A → Continuous g → (∀ a : A, g a ∈ Φ a.val) →
    ∃ (U : Set X) (f : U → Y),
      IsOpen U ∧ A ⊆ U ∧ Continuous f ∧ (∀ u : U, f u ∈ Φ u.val) ∧
      ∀ (a : A) (ha : a.val ∈ U), f ⟨a.val, ha⟩ = g a

/-- Hausdorff-metric (`ρ`-) continuity of a set-valued map `Φ : X → Set Y`. -/
abbrev IsHausdorffContinuousMulti {X Y : Type u} [TopologicalSpace X] [MetricSpace Y]
    (Φ : X → Set Y) : Prop :=
  ∀ (x : X) (ε : ℝ), 0 < ε →
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ x' ∈ U,
      (∀ y ∈ Φ x, ∃ z ∈ Φ x', dist y z < ε) ∧ (∀ z ∈ Φ x', ∃ y ∈ Φ x, dist y z < ε)

/-- A space `X` has Haver's property `C` (is a `C`-space). -/
abbrev IsCSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : ℕ → Set (Set X), (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ) →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰 n, V ⊆ U) ∧ (𝒱 n).PairwiseDisjoint id) ∧
      ⋃ n, ⋃₀ 𝒱 n = univ

/-- A space `X` is strongly countable-dimensional (countable union of closed finite-dim sets). -/
abbrev IsStronglyCountableDimensional (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ F : ℕ → Set X, (⋃ n, F n = univ) ∧ ∀ n, IsClosed (F n) ∧ ∃ d : ℕ, CoveringDimLe d (F n)

/-- A space `X` is countable-dimensional via finite-dimensional subspaces (`CoveringDimLe`). -/
abbrev IsCountableDimCovering (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ S : ℕ → Set X, (⋃ n, S n = univ) ∧ ∀ n, ∃ d : ℕ, CoveringDimLe d (S n)

/-- Convexity of a real-valued function `g` on a subset `C` of a real vector space. -/
abbrev IsConvexRealFun {X : Type u} [AddCommGroup X] [Module ℝ X]
    (C : Set X) (g : X → ℝ) : Prop :=
  ∀ x ∈ C, ∀ y ∈ C, ∀ t : ℝ, 0 ≤ t → t ≤ 1 → g (t • x + (1 - t) • y) ≤ t * g x + (1 - t) * g y

/-- A real-valued function `f : C → ℝ` on a convex subset `C` of a normed space is locally
delta-convex. -/
abbrev IsLocallyDeltaConvex {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (C : Set X) (f : C → ℝ) : Prop :=
  ∀ x : C, ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ IsRealConvex (C ∩ U) ∧
    ∃ g h : X → ℝ,
      Continuous (fun p : (C ∩ U : Set X) => g p.val) ∧
      Continuous (fun p : (C ∩ U : Set X) => h p.val) ∧
      IsConvexRealFun (C ∩ U) g ∧ IsConvexRealFun (C ∩ U) h ∧
      ∀ p : C, p.val ∈ U → f p = g p.val - h p.val

/-- A real-valued function on a metric space is locally Lipschitz. -/
abbrev IsLocallyLipschitzReal {X : Type u} [MetricSpace X] (f : X → ℝ) : Prop :=
  ∀ x : X, ∃ (U : Set X) (L : ℝ), IsOpen U ∧ x ∈ U ∧ 0 ≤ L ∧
    ∀ y ∈ U, ∀ z ∈ U, |f y - f z| ≤ L * dist y z


/-! ### Source `qagt-v31n2-p65-hrusak` -/

/-- Existence of a universal `F_{σδ}`-ideal on `ℕ` [qagt-v31n2-p65-hrusak, Question 2.2(1), p. 68;
Type A (ZFC)]. Does there exist an `F_{σδ}`-ideal `I` on `ℕ` such that every `F_{σδ}`-ideal `J` on
`ℕ` is isomorphic to `I ↾ X` for some `I`-positive `X ⊆ ℕ`? -/
def HrusakMezaUniversalFSigmaDeltaIdeal : Prop :=
  ∃ I : Set (Set ℕ), IsIdealOnNat I ∧ IsFSigmaDeltaSet (idealAsCantorSet I) ∧
    ∀ J : Set (Set ℕ), IsIdealOnNat J → IsFSigmaDeltaSet (idealAsCantorSet J) →
      ∃ X : Set ℕ, IsIdealPositive I X ∧ AreIdealsIsomorphic J (IdealRestrict I X)

/-- Existence of a universal analytic ideal on `ℕ` [qagt-v31n2-p65-hrusak, Question 2.2(2), p. 68;
Type A (ZFC)]. Does there exist an analytic ideal `I` on `ℕ` such that every analytic ideal `J` on
`ℕ` is isomorphic to `I ↾ X` for some `I`-positive `X ⊆ ℕ`? -/
def HrusakMezaUniversalAnalyticIdeal : Prop :=
  ∃ I : Set (Set ℕ), IsIdealOnNat I ∧ IsAnalyticSet (idealAsCantorSet I) ∧
    ∀ J : Set (Set ℕ), IsIdealOnNat J → IsAnalyticSet (idealAsCantorSet J) →
      ∃ X : Set ℕ, IsIdealPositive I X ∧ AreIdealsIsomorphic J (IdealRestrict I X)

/-- Extreme amenability of `Aut(ℕ, ρ)` for the universal submeasure [qagt-v31n2-p65-hrusak,
Question 2.3, p. 68; Type A (ZFC)]. For the Fraïssé-universal `ℕ`-valued submeasure `ρ` on finite
subsets of `ℕ`, is its automorphism group extremely amenable? -/
def HrusakMezaUniversalSubmeasureAutExtremelyAmenable : Prop :=
  ∀ ρ : Finset ℕ → ℕ, IsFraisseUniversalNatSubmeasure ρ →
    ∀ (K : Type) [TopologicalSpace K], Nonempty K → CompactSpace K → T2Space K →
      ∀ act : SubmeasureAutGroup ρ → K → K,
        @Continuous (SubmeasureAutGroup ρ × K) K
          (@instTopologicalSpaceProd _ _ (submeasureAutTopology ρ) _) _
          (fun p => act p.1 p.2) →
        (∀ (g : SubmeasureAutGroup ρ) (x : K), g.val = 1 → act g x = x) →
        (∀ (g h gh : SubmeasureAutGroup ρ) (x : K),
          gh.val = g.val * h.val → act gh x = act g (act h x)) →
        ∃ x : K, ∀ g : SubmeasureAutGroup ρ, act g x = x


/-! ### Source `qagt-v31n2-p71-ben-el-mechaiekh` -/

/-- Composition of approachable u.s.c. maps with compact intermediate space
[qagt-v31n2-p71-ben-el-mechaiekh, Problem 5, p. 73; Type A (ZFC)]. For Hausdorff uniform spaces
`X, Y, Z` with `X` compact, if `Φ : X → Set Y` and `Ψ : Z → Set X` are uniformly u.s.c.
approachable maps with nonempty values (and `Ψ` compact-valued), must `Φ ∘ Ψ` be approachable? -/
def BenElMechaiekhSaidiCompositionApproachableCompactMiddle : Prop :=
  ∀ (X Y Z : Type) [UniformSpace X] [UniformSpace Y] [UniformSpace Z],
    T2Space X → T2Space Y → T2Space Z → CompactSpace X →
    ∀ (Φ : X → Set Y) (Ψ : Z → Set X),
      IsUniformUsc Φ → IsApproachableMulti Φ → (∀ x, (Φ x).Nonempty) →
      IsUniformUsc Ψ → IsApproachableMulti Ψ → (∀ z, (Ψ z).Nonempty ∧ IsCompact (Ψ z)) →
      IsApproachableMulti (fun z => ⋃ x ∈ Ψ z, Φ x)

/-- Composition of approachable u.s.c. maps with compact target space
[qagt-v31n2-p71-ben-el-mechaiekh, Problem 5, p. 73; Type A (ZFC)]. For Hausdorff uniform spaces
`X, Y, Z` with `Y` compact, if `Φ : X → Set Y` and `Ψ : Z → Set X` are uniformly u.s.c.
approachable maps with nonempty values (and `Ψ` compact-valued), must `Φ ∘ Ψ` be approachable? -/
def BenElMechaiekhSaidiCompositionApproachableCompactTarget : Prop :=
  ∀ (X Y Z : Type) [UniformSpace X] [UniformSpace Y] [UniformSpace Z],
    T2Space X → T2Space Y → T2Space Z → CompactSpace Y →
    ∀ (Φ : X → Set Y) (Ψ : Z → Set X),
      IsUniformUsc Φ → IsApproachableMulti Φ → (∀ x, (Φ x).Nonempty) →
      IsUniformUsc Ψ → IsApproachableMulti Ψ → (∀ z, (Ψ z).Nonempty ∧ IsCompact (Ψ z)) →
      IsApproachableMulti (fun z => ⋃ x ∈ Ψ z, Φ x)

/-- Approachability of Dugundji maps on locally finite polyhedra [qagt-v31n2-p71-ben-el-mechaiekh,
Problem 15, p. 77; Type A (ZFC)]. For every locally finite polyhedron `P` with compatible
uniformity and Hausdorff uniform space `Y`, must every u.s.c. map `Φ : P → Set Y` with nonempty
`PC_Y^∞` values be approachable? -/
def BenElMechaiekhSaidiDugundjiLocallyFinitePolyhedronApproachable : Prop :=
  ∀ (P Y : Type) [UniformSpace P] [UniformSpace Y],
    T2Space P → T2Space Y → IsLocallyFinitePolyhedron P →
    ∀ Φ : P → Set Y, IsUscMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsInfinitelyProximallyConnected (Φ x)) →
      IsApproachableMulti Φ


/-! ### Source `qagt-v31n2-p79-kalapodi` -/

/-- Hausdorff to regular crowded irresolvable Baire spaces [qagt-v31n2-p79-kalapodi, Question, p.
83; Type A (ZFC)]. Does the existence of a nonempty crowded Hausdorff irresolvable Baire space
imply the existence of a nonempty crowded regular irresolvable Baire space? -/
def KalapodiTzannesHausdorffToRegularIrresolvableBaire : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧ T2Space X ∧ IsCrowdedSpace X ∧ ¬ IsResolvableSpace X ∧ BaireSpace X) →
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ RegularSpace Y ∧ T1Space Y ∧ IsCrowdedSpace Y ∧
    ¬ IsResolvableSpace Y ∧ BaireSpace Y

/-- Regular to normal crowded irresolvable Baire spaces [qagt-v31n2-p79-kalapodi, Question, p. 83;
Type A (ZFC)]. Does the existence of a nonempty crowded regular `T₁` irresolvable Baire space
imply the existence of a nonempty crowded normal `T₁` irresolvable Baire space? -/
def KalapodiTzannesRegularToNormalIrresolvableBaire : Prop :=
  (∃ (X : Type) (_ : TopologicalSpace X),
    Nonempty X ∧ RegularSpace X ∧ T1Space X ∧ IsCrowdedSpace X ∧
    ¬ IsResolvableSpace X ∧ BaireSpace X) →
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    Nonempty Y ∧ NormalSpace Y ∧ T1Space Y ∧ IsCrowdedSpace Y ∧
    ¬ IsResolvableSpace Y ∧ BaireSpace Y


/-! ### Source `qagt-v32n1-p1-martinez` -/

/-- Is every `ω₁`-Lindelöf `P`-space a `D`-space? [qagt-v32n1-p1-martinez, Question 1, p. 2; Type
C (Consistency)]. Must every `T₁` `P`-space of Lindelöf degree at most `ℵ₁` be a `D`-space? -/
def MartinezOmegaOneLindelofPSpaceIsD : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsPSpace X → topLindelofDegree X ≤ ℵ₁ → IsDSpace X

/-- Regular `ω₁`-Lindelöf `P`-spaces as `D`-spaces [qagt-v32n1-p1-martinez, p. 2; Type C
(Consistency)]. Must every regular `T₁` `P`-space of Lindelöf degree at most `ℵ₁` be a `D`-space? -/
def MartinezRegularOmegaOneLindelofPSpaceIsD : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsPSpace X → topLindelofDegree X ≤ ℵ₁ → IsDSpace X

/-- Consistency with `¬CH` that every `ω₁`-Lindelöf `P`-space of size `ℵ₂` is `D`
[qagt-v32n1-p1-martinez, Question 6, p. 4; Type C (Consistency)]. Does `¬CH` consistently hold
together with every `T₁` `ω₁`-Lindelöf `P`-space of cardinality `ℵ₂` being a `D`-space? -/
def MartinezNotChOmegaOneLindelofPSpaceSizeAlephTwoIsD : Prop :=
  (ℵ₁ : Cardinal.{0}) < (𝔠 : Cardinal.{0}) ∧ ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsPSpace X → topLindelofDegree X ≤ ℵ₁ → #X = Cardinal.aleph 2 → IsDSpace X


/-! ### Source `qagt-v32n1-p17-georgiou` -/

/-- Regularity of `t_1^Z` on `C(Y, Z)` [qagt-v32n1-p17-georgiou, Question 1, p. 31; Type A (ZFC)].
For every topological space `Y` and regular space `Z`, is `(C(Y, Z), t_1^Z)` regular? -/
def GeorgiouZIsbellTopologyRegular : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    RegularSpace Z → @RegularSpace C(Y, Z) (zIsbellTopology Y Z)

/-- Complete regularity of `t_1^Z` on `C(Y, Z)` [qagt-v32n1-p17-georgiou, Question 2, p. 31; Type
A (ZFC)]. For every topological space `Y` and completely regular space `Z`, is `(C(Y, Z), t_1^Z)`
completely regular? -/
def GeorgiouZIsbellTopologyCompletelyRegular : Prop :=
  ∀ (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z],
    CompletelyRegularSpace Z → @CompletelyRegularSpace C(Y, Z) (zIsbellTopology Y Z)

/-- Distinction between `t_co^Z` and `t_co` [qagt-v32n1-p17-georgiou, Question 3.1, p. 31; Type A
(ZFC)]. Do there exist spaces `Y` and `Z` such that `t_co^Z ≠ t_co` on `C(Y, Z)`? -/
def GeorgiouExistsZCompactOpenDistinctCompactOpen : Prop :=
  ∃ (Y Z : Type) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z),
    zCompactOpenTopology Y Z ≠ ContinuousMap.compactOpen

/-- Distinction between `t_1^Z` and `t_Is` [qagt-v32n1-p17-georgiou, Question 3.2, p. 31; Type A
(ZFC)]. Do there exist spaces `Y` and `Z` such that `t_1^Z ≠ t_Is` on `C(Y, Z)`? -/
def GeorgiouExistsZIsbellDistinctIsbell : Prop :=
  ∃ (Y Z : Type) (_ : TopologicalSpace Y) (_ : TopologicalSpace Z),
    zIsbellTopology Y Z ≠ stdIsbellTopology Y Z

/-- Coincidence of `t_co` and `t_co^ℝ` on `C(ℝ^ω, ℝ)` [qagt-v32n1-p17-georgiou, Question 4, p. 31;
Type A (ZFC)]. Do the compact-open and `ℝ`-compact-open topologies coincide on `C(ℕ → ℝ, ℝ)`? -/
def GeorgiouCompactOpenCoincidesRealPower : Prop :=
  zCompactOpenTopology (ℕ → ℝ) ℝ = ContinuousMap.compactOpen

/-- Coincidence of `t_co` and `t_co^ℕ` on `C(ℕ^ω, ℕ)` [qagt-v32n1-p17-georgiou, Question 5, p. 31;
Type A (ZFC)]. Do the compact-open and `ℕ`-compact-open topologies coincide on `C(ℕ → ℕ, ℕ)`? -/
def GeorgiouCompactOpenCoincidesBaireSpace : Prop :=
  zCompactOpenTopology (ℕ → ℕ) ℕ = ContinuousMap.compactOpen

/-- Continuity of composition for `t_1^Z` under `Z`-corecompactness [qagt-v32n1-p17-georgiou,
Question 7, p. 31; Type A (ZFC)]. If `Y` is `Z`-corecompact, is composition `(f, g) ↦ g.comp f`
continuous with respect to `t_1^Y` and `t_1^Z`? -/
def GeorgiouCompositionContinuousZIsbellZCoreCompact : Prop :=
  ∀ (X Y Z : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z],
    IsZCoreCompact Y Z →
    @Continuous (C(X, Y) × C(Y, Z)) C(X, Z)
      (@instTopologicalSpaceProd _ _ (zIsbellTopology X Y) (zIsbellTopology Y Z))
      (zIsbellTopology X Z)
      (fun p => p.2.comp p.1)

/-- Does `t_co ≠ t_co^{Bool}` occur on `C(Y, Bool)`? [qagt-v32n1-p17-georgiou, Question 10(i), p.
32; Type A (ZFC)]. Does there exist a space `Y` such that `t_co^{Bool} ≠ t_co` on `C(Y, Bool)`? -/
def GeorgiouTwoPointDiscreteCompactOpenDiffers : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    zCompactOpenTopology Y Bool ≠ ContinuousMap.compactOpen

/-- Does `t_Is ≠ t_1^{Bool}` occur on `C(Y, Bool)`? [qagt-v32n1-p17-georgiou, Question 10(ii), p.
32; Type A (ZFC)]. Does there exist a space `Y` such that `t_1^{Bool} ≠ t_Is` on `C(Y, Bool)`? -/
def GeorgiouTwoPointDiscreteIsbellDiffers : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    zIsbellTopology Y Bool ≠ stdIsbellTopology Y Bool

/-- Does `t_co ≠ t_co^Z` occur for `Z = OnePoint ℕ`? [qagt-v32n1-p17-georgiou, Question 11(i), p.
32; Type A (ZFC)]. Does there exist a space `Y` such that `t_co^{OnePoint ℕ} ≠ t_co` on `C(Y,
OnePoint ℕ)`? -/
def GeorgiouConvergentSequenceCompactOpenDiffers : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    zCompactOpenTopology Y (OnePoint ℕ) ≠ ContinuousMap.compactOpen

/-- Does `t_Is ≠ t_1^Z` occur for `Z = OnePoint ℕ`? [qagt-v32n1-p17-georgiou, Question 11(ii), p.
32; Type A (ZFC)]. Does there exist a space `Y` such that `t_1^{OnePoint ℕ} ≠ t_Is` on `C(Y,
OnePoint ℕ)`? -/
def GeorgiouConvergentSequenceIsbellDiffers : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    zIsbellTopology Y (OnePoint ℕ) ≠ stdIsbellTopology Y (OnePoint ℕ)


/-! ### Source `qagt-v32n1-p5-arhangelskii` -/

/-- Homogeneous paracompact non-Lindelöf self-remainder [qagt-v32n1-p5-arhangelskii, Problem 2.18,
p. 12; Type A (ZFC)]. Does there exist a homogeneous paracompact non-Lindelöf nowhere locally
compact Tychonoff space `X` homeomorphic to one of its compactification remainders? -/
def ArhangelskiiTokgozHomogeneousParacompactNonLindelofSelfRemainder : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsHomogeneousSpace X ∧ ParacompactSpace X ∧ ¬ LindelofSpace X ∧
    IsNowhereLocallyCompact X ∧ IsCompactificationRemainder X X

/-- Topological group with para-Lindelöf remainder [qagt-v32n1-p5-arhangelskii, Problem 2.19, p.
12; Type A (ZFC)]. If a Hausdorff topological group `G` has a para-Lindelöf remainder `Y`, must
`G` be a paracompact `p`-space? -/
def ArhangelskiiTokgozGroupParaLindelofRemainderParacompactPSpace : Prop :=
  ∀ (G Y : Type) [Group G] [TopologicalSpace G] [TopologicalSpace Y],
    IsTopologicalGroup G → T2Space G → IsCompactificationRemainder G Y →
    IsParaLindelof Y → IsParacompactPSpace G

/-- Topological group with `σ`-para-Lindelöf remainder [qagt-v32n1-p5-arhangelskii, Problem 2.20,
p. 12; Type A (ZFC)]. If a Hausdorff topological group `G` has a `σ`-para-Lindelöf remainder `Y`,
must `G` be a paracompact `p`-space? -/
def ArhangelskiiTokgozGroupSigmaParaLindelofRemainderParacompactPSpace : Prop :=
  ∀ (G Y : Type) [Group G] [TopologicalSpace G] [TopologicalSpace Y],
    IsTopologicalGroup G → T2Space G → IsCompactificationRemainder G Y →
    IsSigmaParaLindelof Y → IsParacompactPSpace G

/-- Spaces with a `σ`-locally countable base as `p`-spaces [qagt-v32n1-p5-arhangelskii, Problem
3.4, p. 14; Type A (ZFC)]. Is every Tychonoff space with a `σ`-locally countable base an
Arhangel'skii `p`-space? -/
def ArhangelskiiTokgozSigmaLocallyCountableBaseIsPSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → HasSigmaLocallyCountableBase X → IsArhangelskiiPSpace X


/-! ### Source `qagt-v32n2-p79-nyikos` -/

/-- Williams's uniform box power problem for compacta [qagt-v32n2-p79-nyikos, Problem 1, p. 80;
Type A (ZFC)]. For every compact Hausdorff uniform space `X`, is its denumerable uniform box power
`(ℕ → X, ubox)` normal? -/
def NyikosWilliamsCompactUniformBoxPowerNormal : Prop :=
  ∀ (X : Type) [UniformSpace X],
    CompactSpace X → T2Space X → @NormalSpace (ℕ → X) (uniformBoxPowerTopology X)

/-- Normality of the uniform box power of a proximal uniform space [qagt-v32n2-p79-nyikos, Problem
3, p. 83; Type A (ZFC)]. For every proximal separated uniform space `(X, 𝒟)`, is its denumerable
uniform box power normal? -/
def NyikosProximalUniformBoxPowerNormal : Prop :=
  ∀ (X : Type) [UniformSpace X],
    IsProximalUniformSpace X → @NormalSpace (ℕ → X) (uniformBoxPowerTopology X)

/-- Existence of a normal uniform box power for proximal spaces [qagt-v32n2-p79-nyikos, Problem 5,
p. 83; Type A (ZFC)]. Does every proximal space `X` admit a compatible proximal uniformity whose
denumerable uniform box power is normal? -/
def NyikosProximalSomeUniformBoxPowerNormal : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X],
    IsProximalSpace X →
    ∃ u : UniformSpace X, u.toTopologicalSpace = t ∧
      @IsProximalUniformSpace X u ∧ @NormalSpace (ℕ → X) (@uniformBoxPowerTopology X u)

/-- Metrizability of submetrizable proximal spaces [qagt-v32n2-p79-nyikos, Problem 9, p. 87; Type
A (ZFC)]. Is every submetrizable proximal space metrizable? -/
def NyikosSubmetrizableProximalMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsProximalSpace X → IsSubmetrizable X → MetrizableSpace X

/-- Shrinking property of proximal spaces [qagt-v32n2-p79-nyikos, Problem 11, p. 88; Type A
(ZFC)]. Must every proximal space be a shrinking space? -/
def NyikosProximalSpaceIsShrinking : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsProximalSpace X → IsShrinkingSpace X

/-- Weak shrinking property of proximal spaces [qagt-v32n2-p79-nyikos, Problem 12, p. 88; Type A
(ZFC)]. Must every proximal space be weak shrinking? -/
def NyikosProximalSpaceIsWeakShrinking : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsProximalSpace X → IsWeakShrinkingSpace X

/-- Semi-proximality of Fréchet products of semi-proximal spaces [qagt-v32n2-p79-nyikos, Problem
14, p. 89; Type A (ZFC)]. If `X` and `Y` are semi-proximal and `X × Y` is Fréchet–Urysohn, must `X
× Y` be semi-proximal? -/
def NyikosProductSemiProximalFrechetIsSemiProximal : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsSemiProximalSpace X → IsSemiProximalSpace Y →
    FrechetUrysohnSpace (X × Y) → IsSemiProximalSpace (X × Y)

/-- Countable product of semi-proximal spaces [qagt-v32n2-p79-nyikos, Problem 15, p. 89; Type A
(ZFC)]. If every finite subproduct of `(X_n)` is semi-proximal, must `∀ n, X n` be semi-proximal? -/
def NyikosCountableProductSemiProximal : Prop :=
  ∀ (X : ℕ → Type) [∀ n, TopologicalSpace (X n)],
    (∀ F : Finset ℕ, IsSemiProximalSpace (∀ i : F, X i.val)) →
    IsSemiProximalSpace (∀ n : ℕ, X n)

/-- Fréchet–Urysohn property of countable products of semi-proximal spaces [qagt-v32n2-p79-nyikos,
Problem 16, p. 89; Type A (ZFC)]. If every finite subproduct of `(X_n)` is semi-proximal, must `∀
n, X n` be Fréchet–Urysohn? -/
def NyikosCountableProductSemiProximalFrechet : Prop :=
  ∀ (X : ℕ → Type) [∀ n, TopologicalSpace (X n)],
    (∀ F : Finset ℕ, IsSemiProximalSpace (∀ i : F, X i.val)) →
    FrechetUrysohnSpace (∀ n : ℕ, X n)

/-- Countable product of semi-proximal spaces with Fréchet finite subproducts
[qagt-v32n2-p79-nyikos, Problem 17, p. 90; Type A (ZFC)]. If each `X n` is semi-proximal and every
finite subproduct is Fréchet–Urysohn, must `∀ n, X n` be Fréchet–Urysohn? -/
def NyikosCountableProductSemiProximalFiniteFrechet : Prop :=
  ∀ (X : ℕ → Type) [∀ n, TopologicalSpace (X n)],
    (∀ n, IsSemiProximalSpace (X n)) →
    (∀ F : Finset ℕ, FrechetUrysohnSpace (∀ i : F, X i.val)) →
    FrechetUrysohnSpace (∀ n : ℕ, X n)

/-- ZFC countable product of Fréchet spaces failing Fréchet–Urysohn [qagt-v32n2-p79-nyikos,
Problem 18, p. 90; Type C (Consistency)]. Does there exist in ZFC a countable family `(X_n)` of
Tychonoff spaces whose finite subproducts are all Fréchet–Urysohn, while `∀ n, X n` is not
Fréchet–Urysohn? -/
def NyikosZfcCountableProductFrechetNotFrechet : Prop :=
  ∃ (X : ℕ → Type) (_ : ∀ n, TopologicalSpace (X n)),
    (∀ n, T35Space (X n)) ∧
    (∀ F : Finset ℕ, FrechetUrysohnSpace (∀ i : F, X i.val)) ∧
    ¬ FrechetUrysohnSpace (∀ n : ℕ, X n)

/-- Countable product of `w`-spaces failing to be a `w`-space [qagt-v32n2-p79-nyikos, Problem 19,
p. 90; Type A (ZFC)]. Does there exist a countable family `(X_n)` of Tychonoff `w`-spaces whose
finite subproducts are all `w`-spaces, while `∀ n, X n` is not a `w`-space? -/
def NyikosCountableProductWSpaceNotWSpace : Prop :=
  ∃ (X : ℕ → Type) (_ : ∀ n, TopologicalSpace (X n)),
    (∀ n, T35Space (X n)) ∧
    (∀ F : Finset ℕ, IsGruenhageSmallWSpace (∀ i : F, X i.val)) ∧
    ¬ IsGruenhageSmallWSpace (∀ n : ℕ, X n)

/-- Indeterminacy of the Morita `P`-space game [qagt-v32n2-p79-nyikos, Problem 20, p. 90; Type A
(ZFC)]. Does there exist a Hausdorff space `X` on which neither player has a winning strategy in
the Morita `P`-space game? -/
def NyikosMoritaPSpaceGameIndeterminate : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ ¬ MoritaPGamePlayer1Wins X ∧ ¬ MoritaPGamePlayer2Wins X


/-! ### Source `qagt-v32n2-p93-tartir` -/

/-- Compactness of nearly metacompact countably compact Hausdorff spaces [qagt-v32n2-p93-tartir,
Question 2, p. 93; Type A (ZFC)]. Is every nearly metacompact, countably compact Hausdorff space
compact? -/
def TartirNearlyMetacompactCountablyCompactIsCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → CountablyCompactSpace X → IsNearlyMetacompact X → CompactSpace X

/-- Uniform dense witness for nearly metacompact spaces [qagt-v32n2-p93-tartir, Question 7, p. 93;
Type A (ZFC)]. Must every nearly metacompact space `X` have a fixed dense set `D` on which `X` is
nearly metacompact? -/
def TartirNearlyMetacompactUniformDenseSubset : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsNearlyMetacompact X → ∃ D : Set X, IsNearlyMetacompactOn X D

/-- Uniform dense witness for nearly meta-Lindelöf spaces [qagt-v32n2-p93-tartir, Question 7, p.
93; Type A (ZFC)]. Must every nearly meta-Lindelöf space `X` have a fixed dense set `D` on which
`X` is nearly meta-Lindelöf? -/
def TartirNearlyMetaLindelofUniformDenseSubset : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsNearlyMetaLindelof X → ∃ D : Set X, IsNearlyMetaLindelofOn X D

/-- Compactness from nearly metacompactness on a fixed dense set [qagt-v32n2-p93-tartir, Question
9, p. 94; Type A (ZFC)]. If a countably compact Hausdorff space `X` is nearly metacompact on a
fixed dense subset `D`, must `X` be compact? -/
def TartirNearlyMetacompactOnDenseCountablyCompactIsCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → CountablyCompactSpace X →
    (∃ D : Set X, IsNearlyMetacompactOn X D) → CompactSpace X

/-- Hechler's relative-compactness Tychonoff question [qagt-v32n2-p93-tartir, Question 14, p. 94;
Type A (ZFC)]. If a regular subspace `Y` of a Hausdorff space `X` is compact in `X`, must `Y` be
Tychonoff? -/
def TartirHechlerRegularCompactInHausdorffIsTychonoff : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (Y : Set X),
    T2Space X → RegularSpace Y → IsCompactIn Y → T35Space Y

/-- Small nearly metacompact countably compact Hausdorff spaces [qagt-v32n2-p93-tartir, Question
24, p. 96; Type A (ZFC)]. Is every nearly metacompact, countably compact Hausdorff space of
cardinality at most `ℵ₁` compact? -/
def TartirNearlyMetacompactCountablyCompactAlephOneCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → CountablyCompactSpace X → IsNearlyMetacompact X → #X ≤ ℵ₁ →
    CompactSpace X

/-- Small spaces nearly metacompact on a fixed dense set [qagt-v32n2-p93-tartir, Question 25, p.
96; Type A (ZFC)]. Is every countably compact Hausdorff space of cardinality at most `ℵ₁` that is
nearly metacompact on a fixed dense set compact? -/
def TartirNearlyMetacompactOnDenseAlephOneCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → CountablyCompactSpace X →
    (∃ D : Set X, IsNearlyMetacompactOn X D) → #X ≤ ℵ₁ → CompactSpace X


/-! ### Source `qagt-v33n2-p61-protasov` -/

/-- Countable partition of a group into non-left-`|G|`-large subsets [qagt-v33n2-p61-protasov,
Question 1, p. 66; Type A (ZFC)]. Can every infinite group `G` be partitioned into countably many
subsets none of which is left `#G`-large? -/
def ProtasovSlobodianiukPartitionCountablyManyNotLeftKappaLarge : Prop :=
  ∀ (G : Type) [Group G], Infinite G →
    ∃ A : ℕ → Set G, Pairwise (fun m n => Disjoint (A m) (A n)) ∧
      ⋃ n, A n = univ ∧ ∀ n, ¬ IsLeftKappaLarge #G (A n)

/-- Countable partition of a group into `|G|`-small subsets [qagt-v33n2-p61-protasov, Question 2,
p. 66; Type A (ZFC)]. Can every infinite group `G` be partitioned into countably many `#G`-small
subsets? -/
def ProtasovSlobodianiukPartitionCountablyManySmallSubsets : Prop :=
  ∀ (G : Type) [Group G], Infinite G →
    ∃ A : ℕ → Set G, Pairwise (fun m n => Disjoint (A m) (A n)) ∧
      ⋃ n, A n = univ ∧ ∀ n, IsKappaSmall #G (A n)

/-- Partitioning `G` into `|G|` two-sided `κ`-thick subsets [qagt-v33n2-p61-protasov, Question 3,
p. 67; Type A (ZFC)]. For every infinite group `G` and infinite cardinal `κ < #G`, can `G` be
partitioned into `#G` many two-sided `κ`-thick subsets? -/
def ProtasovSlobodianiukPartitionManyTwoSidedKappaThick : Prop :=
  ∀ (G : Type) [Group G] (κ : Cardinal.{0}),
    Infinite G → ℵ₀ ≤ κ → κ < #G →
    ∃ A : G → Set G, Pairwise (fun i j => Disjoint (A i) (A j)) ∧
      ⋃ i, A i = univ ∧ ∀ i, IsTwoSidedKappaThick κ (A i)

/-- Maximal regular `κ`-bounded topology on singular abelian groups [qagt-v33n2-p61-protasov,
Question 4, p. 67; Type A (ZFC)]. Does every abelian group `G` of singular infinite cardinality `κ
= #G` admit a maximal regular translation-invariant `κ`-bounded topology? -/
def ProtasovSlobodianiukSingularAbelianMaximalRegularKappaBounded : Prop :=
  ∀ (G : Type) [CommGroup G],
    Infinite G → ¬ Cardinal.IsRegular #G →
    ∃ t : TopologicalSpace G,
      @IsMaximalTopology G t ∧ @RegularSpace G t ∧
      (∀ g : G, @Continuous G G t t (fun x => g * x)) ∧
      ∀ U : Set G, @IsOpen G t U → U.Nonempty →
        ∃ K : Set G, #K < #G ∧ ⋃ g ∈ K, (fun x => g * x) '' U = univ


/-! ### Source `qagt-v33n2-p93-chatyrko` -/

/-- Baire property of unions of homeomorphic images of Vitali sets [qagt-v33n2-p93-chatyrko,
Question 3.1, p. 97; Type A (ZFC)]. In an uncountable nonmeager abelian Hausdorff group `G` with
countable dense subgroup `Q`, must a finite union `⋃ i, f i '' U i` (`U i ∈ SV(Q)`, `f i : G ≃ₜ
G`) lack the Baire property? -/
def ChatyrkoNyagahakwaHomeoImagesVitaliUnionNoBaireProperty : Prop :=
  ∀ (G : Type) [AddCommGroup G] [TopologicalSpace G],
    T2Space G → Continuous (fun p : G × G => p.1 - p.2) → ¬ Countable G →
    ¬ IsMeagre (univ : Set G) →
    ∀ Q : Set G, (0 : G) ∈ Q → (∀ x ∈ Q, ∀ y ∈ Q, x - y ∈ Q) → Q.Countable → Dense Q →
      ∀ (n : ℕ) (U : Fin (n + 2) → Set G) (f : Fin (n + 2) → G ≃ₜ G),
        (∀ i, InFiniteUnionVitali Q (U i)) →
        ¬ HasBaireProperty (⋃ i, f i '' U i)

/-- Connected infinite box product of Hausdorff spaces [qagt-v33n2-p93-chatyrko, Question 3.2, p.
100; Type A (ZFC)]. Does there exist an infinite family `(X_i)` of nontrivial connected Hausdorff
spaces whose box product is connected? -/
def ChatyrkoNyagahakwaConnectedHausdorffBoxProduct : Prop :=
  ∃ (ι : Type) (_ : Infinite ι) (X : ι → Type) (_ : ∀ i, TopologicalSpace (X i)),
    (∀ i, Nontrivial (X i) ∧ T2Space (X i) ∧ ConnectedSpace (X i)) ∧
    @ConnectedSpace (∀ i, X i) (boxProductTopology X)

/-- Inclusion of Vitali topologies vs. semigroups [qagt-v33n2-p93-chatyrko, Question 3.4, p. 101;
Type A (ZFC)]. For countable dense subgroups `Q₁, Q₂` of an uncountable nonmeager abelian
Hausdorff group `G`, does `τ(Q₁) ⊆ τ(Q₂)` imply `SV(Q₁) ⊆ SV(Q₂)`? -/
def ChatyrkoNyagahakwaVitaliTopologyInclusionImpliesSemigroup : Prop :=
  ∀ (G : Type) [AddCommGroup G] [TopologicalSpace G],
    T2Space G → Continuous (fun p : G × G => p.1 - p.2) → ¬ Countable G →
    ¬ IsMeagre (univ : Set G) →
    ∀ Q₁ Q₂ : Set G,
      (0 : G) ∈ Q₁ → (∀ x ∈ Q₁, ∀ y ∈ Q₁, x - y ∈ Q₁) → Q₁.Countable → Dense Q₁ →
      (0 : G) ∈ Q₂ → (∀ x ∈ Q₂, ∀ y ∈ Q₂, x - y ∈ Q₂) → Q₂.Countable → Dense Q₂ →
      (∀ U : Set G, @IsOpen G (vitaliTopology Q₁) U → @IsOpen G (vitaliTopology Q₂) U) →
      ∀ U : Set G, InFiniteUnionVitali Q₁ U → InFiniteUnionVitali Q₂ U


/-! ### Source `qagt-v34n1-p1-clontz` -/

/-- Collapse of `k`-tactics in Gruenhage's compact-point game [qagt-v34n1-p1-clontz, Questions 1.6
& 1.7, pp. 2–3; Type A (ZFC)]. For every locally compact Hausdorff space `X` and `k : ℕ`, does a
winning `k`-tactic for `K` in `Gru_{K, P}(X)` imply `X` is metacompact? -/
def ClontzGruenhageKTacticImpliesMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (k : ℕ),
    LocallyCompactSpace X → T2Space X →
    GruenhageCompactPointKTacticWins X k → MetacompactSpace X

/-- Collapse of `k`-Markov strategies in Gruenhage's compact-point game [qagt-v34n1-p1-clontz,
Questions 1.6 & 1.7, pp. 2–3; Type A (ZFC)]. For every locally compact Hausdorff space `X` and `k
: ℕ`, does a winning `k`-Markov strategy for `K` in `Gru_{K, P}(X)` imply `X` is `σ`-metacompact? -/
def ClontzGruenhageKMarkovImpliesSigmaMetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (k : ℕ),
    LocallyCompactSpace X → T2Space X →
    GruenhageCompactPointKMarkovWins X k → IsSigmaMetacompact X


/-! ### Source `qagt-v35n1-p1-tkachuk` -/

/-- Čech-completeness of `FC(X)` for scattered `ω`-monolithic compacta [qagt-v35n1-p1-tkachuk,
Problem 1, p. 5; Type A (ZFC)]. If `X` is a scattered compact Hausdorff `ω`-monolithic space of
countable tightness, must `FC(X)` be Čech-complete? -/
def TkachukScatteredOmegaMonolithicCtFcCechComplete : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → ScatteredSpace X →
    IsOmegaMonolithic X → CountablyTightSpace X → IsCechComplete (gDeltaPoints X)

/-- Dense Čech-complete subspace of `FC(K)` for Gul'ko compacta [qagt-v35n1-p1-tkachuk, Problem 2,
p. 5; Type A (ZFC)]. If `K` is Gul'ko compact, must `FC(K)` contain a dense Čech-complete
subspace? -/
def TkachukGulkoCompactFcDenseCechComplete : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    IsGulkoCompact K →
    ∃ D : Set (gDeltaPoints K), Dense D ∧ IsCechComplete D

/-- Pseudocompleteness of `FC(K)` for Corson compacta [qagt-v35n1-p1-tkachuk, Problem 3, p. 6;
Type A (ZFC)]. Must `FC(K)` be pseudocomplete for every Corson compactum `K`? -/
def TkachukCorsonCompactFcPseudocomplete : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → CorsonCompactSpace K → IsPseudocomplete (gDeltaPoints K)

/-- Are weakly Eberlein compacta Eberlein compact? [qagt-v35n1-p1-tkachuk, Problem 4, p. 7; Type C
(Consistency)]. Is every weakly Eberlein compact space Eberlein compact in ZFC? -/
def TkachukWeaklyEberleinIsEberlein : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    IsWeaklyEberleinCompact K → EberleinCompactSpace K

/-- Are weakly Eberlein compacta Corson compact? [qagt-v35n1-p1-tkachuk, Problem 5, p. 7; Type C
(Consistency)]. Is every weakly Eberlein compact space Corson compact in ZFC? -/
def TkachukWeaklyEberleinIsCorson : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    IsWeaklyEberleinCompact K → CorsonCompactSpace K

/-- Compact spaces splitting over Corson compacta [qagt-v35n1-p1-tkachuk, Problem 6, p. 7; Type C
(Consistency)]. If a compact Hausdorff space `X` splits over the class of Corson compacta, must
`X` be Corson compact in ZFC? -/
def TkachukCompactSplitsOverCorsonIsCorson : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∀ A : Set X, ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      CompactSpace Y ∧ T2Space Y ∧ CorsonCompactSpace Y ∧
      Continuous f ∧ f ⁻¹' (f '' A) = A) →
    CorsonCompactSpace X

/-- Compact spaces splitting over Gul'ko compacta [qagt-v35n1-p1-tkachuk, Problem 7, p. 7; Type C
(Consistency)]. If a compact Hausdorff space `X` splits over the class of Gul'ko compacta, must
`X` be Gul'ko compact in ZFC? -/
def TkachukCompactSplitsOverGulkoIsGulko : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∀ A : Set X, ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      IsGulkoCompact Y ∧ Continuous f ∧ f ⁻¹' (f '' A) = A) →
    IsGulkoCompact X

/-- Continuous images of weakly Eberlein compacta [qagt-v35n1-p1-tkachuk, Problem 8, p. 7; Type A
(ZFC)]. Is every continuous Hausdorff image of a weakly Eberlein compact space weakly Eberlein
compact? -/
def TkachukContinuousImageWeaklyEberlein : Prop :=
  ∀ (K L : Type) [TopologicalSpace K] [TopologicalSpace L] (f : K → L),
    IsWeaklyEberleinCompact K → T2Space L → Continuous f → Surjective f →
    IsWeaklyEberleinCompact L

/-- Squares of weakly Eberlein compacta [qagt-v35n1-p1-tkachuk, Problem 9, p. 7; Type A (ZFC)]. If
`K` is weakly Eberlein compact, must `K × K` be weakly Eberlein compact? -/
def TkachukSquareWeaklyEberlein : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    IsWeaklyEberleinCompact K → IsWeaklyEberleinCompact (K × K)

/-- ZFC strongly monotonically monolithic space without point-countable base
[qagt-v35n1-p1-tkachuk, Problem 10, p. 11; Type C (Consistency)]. Does there exist in ZFC a
strongly monotonically monolithic Tychonoff space lacking a point-countable base? -/
def TkachukZfcStronglyMonotonicallyMonolithicNoPcb : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsStronglyMonotonicallyMonolithic X ∧ ¬ HasPointCountableBase X

/-- Dense metrizable subspace of monotonically monolithic compacta [qagt-v35n1-p1-tkachuk, Problem
11, p. 12; Type A (ZFC)]. Must every monotonically monolithic compact Hausdorff space have a dense
metrizable subspace? -/
def TkachukMonotonicallyMonolithicCompactDenseMetrizable : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → IsMonotonicallyMonolithic K →
    ∃ D : Set K, Dense D ∧ MetrizableSpace D

/-- Metrizability of ccc monotonically monolithic compacta [qagt-v35n1-p1-tkachuk, Problem 12, p.
12; Type C (Consistency)]. If `K` is a monotonically monolithic compact Hausdorff space with `c(K)
≤ ℵ₀`, must `K` be metrizable in ZFC? -/
def TkachukMonotonicallyMonolithicCompactCccMetrizable : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → IsMonotonicallyMonolithic K →
    topCellularity K ≤ ℵ₀ → MetrizableSpace K

/-- Strongly monotonically `ω`-monolithic spaces with caliber `ω₁` [qagt-v35n1-p1-tkachuk, Problem
13, p. 14; Type C (Consistency)]. Is every strongly monotonically `ω`-monolithic Tychonoff space
with caliber `ω₁` second countable in ZFC? -/
def TkachukStronglyMonotonicallyOmegaMonolithicCaliberAlephOneSecondCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsStronglyMonotonicallyOmegaMonolithic X →
    HasCaliber X OrdinalCombinatorics.OmegaOne → SecondCountableTopology X

/-- Monotonically monolithic spaces with caliber `ω₁` [qagt-v35n1-p1-tkachuk, Problem 14, p. 14;
Type A (ZFC)]. Must every monotonically monolithic Tychonoff space with caliber `ω₁` have a
countable network? -/
def TkachukMonotonicallyMonolithicCaliberAlephOneCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsMonotonicallyMonolithic X →
    HasCaliber X OrdinalCombinatorics.OmegaOne → HasCountableNetwork X

/-- Monotonically monolithic Lindelöf spaces with caliber `ω₁` [qagt-v35n1-p1-tkachuk, Problem 15,
p. 14; Type A (ZFC)]. Must every monotonically monolithic Lindelöf Tychonoff space with caliber
`ω₁` have a countable network? -/
def TkachukMonotonicallyMonolithicLindelofCaliberAlephOneCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X → IsMonotonicallyMonolithic X →
    HasCaliber X OrdinalCombinatorics.OmegaOne → HasCountableNetwork X

/-- Collins–Roscoe property for monotonically monolithic compacta [qagt-v35n1-p1-tkachuk, Problem
16, p. 15; Type A (ZFC)]. Must every monotonically monolithic compact Hausdorff space be a
Collins–Roscoe space? -/
def TkachukMonotonicallyMonolithicCompactCollinsRoscoe : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → IsMonotonicallyMonolithic K → IsCollinsRoscoeSpace K

/-- Collins–Roscoe property for monotonically monolithic Lindelöf `Σ`-spaces
[qagt-v35n1-p1-tkachuk, Problem 17, p. 15; Type A (ZFC)]. Must every monotonically monolithic
Lindelöf `Σ`-space be a Collins–Roscoe space? -/
def TkachukMonotonicallyMonolithicLindelofSigmaCollinsRoscoe : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsLindelofSigmaSpace X → IsMonotonicallyMonolithic X → IsCollinsRoscoeSpace X

/-- Dense metrizable subspace of Collins–Roscoe compacta [qagt-v35n1-p1-tkachuk, Problem 18, p.
15; Type A (ZFC)]. Must every compact Hausdorff Collins–Roscoe space have a dense metrizable
subspace? -/
def TkachukCollinsRoscoeCompactDenseMetrizable : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → IsCollinsRoscoeSpace K →
    ∃ D : Set K, Dense D ∧ MetrizableSpace D

/-- ZFC strongly monotonically monolithic non-meta-Lindelöf space [qagt-v35n1-p1-tkachuk, Problem
19, p. 15; Type C (Consistency)]. Does there exist in ZFC a strongly monotonically monolithic
Tychonoff space that is not meta-Lindelöf? -/
def TkachukZfcStronglyMonotonicallyMonolithicNotMetaLindelof : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ IsStronglyMonotonicallyMonolithic X ∧ ¬ IsMetaLindelof X

/-- Hereditary meta-Lindelöfness of Lindelöf `Σ` `C_p(X)` [qagt-v35n1-p1-tkachuk, Problem 20, p.
17; Type A (ZFC)]. If `C_p(X)` is a Lindelöf `Σ`-space, must every subspace of `C_p(X)` be
meta-Lindelöf? -/
def TkachukCpLindelofSigmaHereditarilyMetaLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsLindelofSigmaSpace (CpSpace X) →
    ∀ Y : Set (CpSpace X), IsMetaLindelof Y

/-- Hereditary `D`-property of Lindelöf `Σ` `C_p(X)` [qagt-v35n1-p1-tkachuk, Problems 21 & 43, pp.
17, 24; Type A (ZFC)]. If `C_p(X)` is a Lindelöf `Σ`-space, must every subspace of `C_p(X)` be a
`D`-space? -/
def TkachukCpLindelofSigmaHereditarilyD : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsLindelofSigmaSpace (CpSpace X) →
    ∀ Y : Set (CpSpace X), IsDSpace Y

/-- Collins–Roscoe property of `C_p(K)` for Corson compacta [qagt-v35n1-p1-tkachuk, Problem 22, p.
17; Type A (ZFC)]. If `K` is Corson compact, must `C_p(K)` be a Collins–Roscoe space? -/
def TkachukCorsonCompactCpCollinsRoscoe : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → CorsonCompactSpace K →
    IsCollinsRoscoeSpace (CpSpace K)

/-- Collins–Roscoe property of `C_p(K)` for monotonically `ω`-monolithic compacta
[qagt-v35n1-p1-tkachuk, Problem 23, p. 18; Type A (ZFC)]. If `K` is a monotonically `ω`-monolithic
compact Hausdorff space, must `C_p(K)` be a Collins–Roscoe space? -/
def TkachukMonotonicallyOmegaMonolithicCompactCpCollinsRoscoe : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → IsMonotonicallyOmegaMonolithic K →
    IsCollinsRoscoeSpace (CpSpace K)

/-- Collins–Roscoe property of `C_p(C_p(X))` [qagt-v35n1-p1-tkachuk, Problem 24, p. 18; Type A
(ZFC)]. If a Tychonoff space `X` is Collins–Roscoe, must `C_p(C_p(X))` be Collins–Roscoe? -/
def TkachukCollinsRoscoeCpCpCollinsRoscoe : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsCollinsRoscoeSpace X →
    IsCollinsRoscoeSpace (CpSpace (CpSpace X))

/-- Collins–Roscoe property of Lindelöf `Σ` `C_p(X)` [qagt-v35n1-p1-tkachuk, Problem 25, p. 18;
Type A (ZFC)]. If `C_p(X)` is a Lindelöf `Σ`-space, must `C_p(X)` be a Collins–Roscoe space? -/
def TkachukCpLindelofSigmaCollinsRoscoe : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsLindelofSigmaSpace (CpSpace X) → IsCollinsRoscoeSpace (CpSpace X)

/-- Monolithity of Sokolov spaces [qagt-v35n1-p1-tkachuk, Problem 26, p. 20; Type A (ZFC)]. Is
every Sokolov space monolithic? -/
def TkachukSokolovIsMonolithic : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsSokolovSpace X → IsMonolithicSpace X

/-- Cosmicity of hereditarily Sokolov spaces [qagt-v35n1-p1-tkachuk, Problem 27, p. 20; Type A
(ZFC)]. If every subspace of a Tychonoff space `X` is Sokolov, must `X` have a countable network? -/
def TkachukHereditarilySokolovIsCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ Y : Set X, IsSokolovSpace Y) → HasCountableNetwork X

/-- Cosmicity from Sokolov off-diagonal square [qagt-v35n1-p1-tkachuk, Problem 28, p. 20; Type A
(ZFC)]. If `(X × X) \ Δ` is Sokolov, must `X` have a countable network? -/
def TkachukOffDiagonalSokolovIsCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsSokolovSpace ({p : X × X | p.1 ≠ p.2} : Set (X × X)) →
    HasCountableNetwork X

/-- Sokolov spaces with caliber `ω₁` [qagt-v35n1-p1-tkachuk, Problem 29, p. 21; Type A (ZFC)]. If
`X` is Sokolov and has caliber `ω₁`, must `X` have a countable network? -/
def TkachukSokolovCaliberAlephOneIsCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsSokolovSpace X → HasCaliber X OrdinalCombinatorics.OmegaOne → HasCountableNetwork X

/-- Sokolov spaces with a small diagonal [qagt-v35n1-p1-tkachuk, Problem 30, p. 21; Type A (ZFC)].
If `X` is Sokolov and has a small diagonal, must `X` have a countable network? -/
def TkachukSokolovSmallDiagonalIsCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsSokolovSpace X → HasSmallDiagonal X → HasCountableNetwork X

/-- Condensation of `C_p(X)` into a `Σ`-product of reals for Sokolov compacta
[qagt-v35n1-p1-tkachuk, Problem 31, p. 21; Type A (ZFC)]. If `X` is a Sokolov compactum, does
`C_p(X)` inject continuously into a `Σ`-product of copies of `ℝ`? -/
def TkachukSokolovCompactCpCondensesIntoSigmaProduct : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsSokolovSpace X →
    ∃ (ι : Type) (f : CpSpace X → (ι → ℝ)),
      Continuous f ∧ Injective f ∧ ∀ g : CpSpace X, {i : ι | f g i ≠ 0}.Countable

/-- Lindelöfness of realcompact Sokolov spaces [qagt-v35n1-p1-tkachuk, Problem 32, p. 21; Type A
(ZFC)]. Is every realcompact Sokolov space Lindelöf? -/
def TkachukSokolovRealcompactIsLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsSokolovSpace X → IsRealcompactSpace X → LindelofSpace X

/-- Lindelöf finite powers of Sokolov Lindelöf spaces [qagt-v35n1-p1-tkachuk, Problem 33, p. 21;
Type A (ZFC)]. If `X` is Sokolov and Lindelöf, must `Fin n → X` be Lindelöf for every `n : ℕ`? -/
def TkachukSokolovLindelofFinitePowersLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsSokolovSpace X → LindelofSpace X → ∀ n : ℕ, LindelofSpace (Fin n → X)

/-- Finite powers of countably tight Sokolov spaces [qagt-v35n1-p1-tkachuk, Problem 34, p. 22;
Type A (ZFC)]. If `X` is Sokolov with countable tightness, must `Fin n → X` have countable
tightness for all `n : ℕ`? -/
def TkachukSokolovCountablyTightFinitePowers : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsSokolovSpace X → CountablyTightSpace X →
    ∀ n : ℕ, CountablyTightSpace (Fin n → X)

/-- Point-finite cellularity of `C_p(X)` for Sokolov compacta [qagt-v35n1-p1-tkachuk, Problem 35,
p. 22; Type A (ZFC)]. If `X` is Sokolov compact and every point-finite family of nonempty open
subsets of `C_p(X)` is countable, must `X` be metrizable? -/
def TkachukSokolovCompactCpPointFiniteOpenCountableMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsSokolovSpace X →
    (∀ 𝒰 : Set (Set (CpSpace X)),
      (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) →
      (∀ f : CpSpace X, {U ∈ 𝒰 | f ∈ U}.Finite) → 𝒰.Countable) →
    MetrizableSpace X

/-- Point-countable `π`-base in Sokolov spaces [qagt-v35n1-p1-tkachuk, Problem 36, p. 22; Type A
(ZFC)]. Must every Sokolov space have a point-countable `π`-base? -/
def TkachukSokolovHasPointCountablePiBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsSokolovSpace X → HasPointCountablePiBase X

/-- Subspaces of perfectly normal compacta as `D`-spaces [qagt-v35n1-p1-tkachuk, Problem 39, p.
23; Type C (Consistency)]. Must every subspace of a perfectly normal compact Hausdorff space be a
`D`-space? -/
def TkachukSubspacePerfectlyNormalCompactIsD : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → PerfectlyNormalSpace K →
    ∀ Y : Set K, IsDSpace Y

/-- `D`-property of `C_p(C_p(K))` for compacta [qagt-v35n1-p1-tkachuk, Problem 41, p. 24; Type A
(ZFC)]. Must `C_p(C_p(K))` be a `D`-space for every compact Hausdorff space `K`? -/
def TkachukCompactCpCpIsDSpace : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → IsDSpace (CpSpace (CpSpace K))

/-- `D`-property of `C_{p,n}(K)` for Corson compacta [qagt-v35n1-p1-tkachuk, Problem 42, p. 24;
Type A (ZFC)]. For every Corson compact space `K` and `n : ℕ`, must `C_{p,n}(K)` be a `D`-space? -/
def TkachukCorsonCompactIteratedCpIsD : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → CorsonCompactSpace K →
    ∀ n : ℕ, @IsDSpace (IteratedCpPair K n).fst (IteratedCpPair K n).snd

/-- `D`-property of `C_{p,n}(K)` for Sokolov compacta [qagt-v35n1-p1-tkachuk, Problem 42, p. 24;
Type A (ZFC)]. For every Sokolov compact Hausdorff space `K` and `n : ℕ`, must `C_{p,n}(K)` be a
`D`-space? -/
def TkachukSokolovCompactIteratedCpIsD : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → IsSokolovSpace K →
    ∀ n : ℕ, @IsDSpace (IteratedCpPair K n).fst (IteratedCpPair K n).snd

/-- Is `ℝ^{ω₁}` a `D`-space? [qagt-v35n1-p1-tkachuk, Problem 44, p. 24; Type A (ZFC)]. Is the
product space `Ω₁ → ℝ` a `D`-space? -/
def TkachukRealPowerOmegaOneIsDSpace : Prop :=
  IsDSpace (OrdinalCombinatorics.OmegaOne → ℝ)

/-- Lindelöfness of realcompact monotonically retractable spaces [qagt-v35n1-p1-tkachuk, Problem
45, p. 28; Type A (ZFC)]. Is every realcompact monotonically retractable space Lindelöf? -/
def TkachukMonotonicallyRetractableRealcompactIsLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMonotonicallyRetractable X → IsRealcompactSpace X → LindelofSpace X

/-- Monotonically retractable spaces with caliber `ω₁` [qagt-v35n1-p1-tkachuk, Problem 46, p. 28;
Type A (ZFC)]. If `X` is monotonically retractable and has caliber `ω₁`, must `X` have a countable
network? -/
def TkachukMonotonicallyRetractableCaliberAlephOneCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMonotonicallyRetractable X →
    HasCaliber X OrdinalCombinatorics.OmegaOne → HasCountableNetwork X

/-- Monotonically retractable spaces with a small diagonal [qagt-v35n1-p1-tkachuk, Problem 47, p.
28; Type A (ZFC)]. If `X` is monotonically retractable and has a small diagonal, must `X` have a
countable network? -/
def TkachukMonotonicallyRetractableSmallDiagonalCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMonotonicallyRetractable X → HasSmallDiagonal X → HasCountableNetwork X

/-- Monotonically retractable off-diagonal square [qagt-v35n1-p1-tkachuk, Problem 48, p. 28; Type
A (ZFC)]. If `(X × X) \ Δ` is monotonically retractable, must `X` have a countable network? -/
def TkachukOffDiagonalMonotonicallyRetractableCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsMonotonicallyRetractable ({p : X × X | p.1 ≠ p.2} : Set (X × X)) →
    HasCountableNetwork X

/-- Hereditarily monotonically retractable spaces [qagt-v35n1-p1-tkachuk, Problem 49, p. 28; Type
A (ZFC)]. If every subspace of a Tychonoff space `X` is monotonically retractable, must `X` have a
countable network? -/
def TkachukHereditarilyMonotonicallyRetractableCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ Y : Set X, IsMonotonicallyRetractable Y) → HasCountableNetwork X

/-- Hereditarily monotonically Sokolov spaces [qagt-v35n1-p1-tkachuk, Problem 50, p. 28; Type A
(ZFC)]. If every subspace of a Tychonoff space `X` is monotonically Sokolov, must `X` have a
countable network? -/
def TkachukHereditarilyMonotonicallySokolovCosmic : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → (∀ Y : Set X, IsMonotonicallySokolovSpace Y) → HasCountableNetwork X

/-- `ω`-modification of scattered compacta as monotonically Sokolov [qagt-v35n1-p1-tkachuk,
Problem 51, p. 29; Type A (ZFC)]. For every scattered compact Hausdorff space `K`, must its
`ω`-modification be monotonically Sokolov? -/
def TkachukScatteredCompactOmegaModMonotonicallySokolov : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → ScatteredSpace K →
    @IsMonotonicallySokolovSpace K (omegaModTopology K)

/-- `ω`-modification of scattered compacta as Sokolov [qagt-v35n1-p1-tkachuk, Problem 52, p. 29;
Type A (ZFC)]. For every scattered compact Hausdorff space `K`, must its `ω`-modification be
Sokolov? -/
def TkachukScatteredCompactOmegaModSokolov : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → ScatteredSpace K →
    @IsSokolovSpace K (omegaModTopology K)

/-- `ω`-modification of scattered Sokolov compacta [qagt-v35n1-p1-tkachuk, Problem 53, p. 29; Type
A (ZFC)]. If `K` is a scattered Sokolov compactum, must its `ω`-modification be monotonically
Sokolov? -/
def TkachukScatteredSokolovCompactOmegaModMonotonicallySokolov : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → ScatteredSpace K → IsSokolovSpace K →
    @IsMonotonicallySokolovSpace K (omegaModTopology K)

/-- `ω`-modification of ordinal compacta `α + 1` [qagt-v35n1-p1-tkachuk, Problem 54, p. 29; Type A
(ZFC)]. For every ordinal `α`, must the `ω`-modification of `Set.Iic α` be monotonically Sokolov? -/
def TkachukOrdinalSuccOmegaModMonotonicallySokolov : Prop :=
  ∀ α : Ordinal.{0}, @IsMonotonicallySokolovSpace (Set.Iic α) (omegaModTopology (Set.Iic α))

/-- Lindelöf subspaces of Eberlein compacta [qagt-v35n1-p1-tkachuk, Problem 55, p. 29; Type A
(ZFC)]. If `K` is Eberlein compact and `L ⊆ K` is Lindelöf, must `L` be a Lindelöf `Σ`-space? -/
def TkachukEberleinLindelofSubspaceIsLindelofSigma : Prop :=
  ∀ (K : Type) [TopologicalSpace K],
    CompactSpace K → T2Space K → EberleinCompactSpace K →
    ∀ L : Set K, LindelofSpace L → IsLindelofSigmaSpace L

/-- Point-countable `π`-base in `C_p(X)` for scattered compacta [qagt-v35n1-p1-tkachuk, Problem
56, p. 31; Type A (ZFC)]. Must `C_p(X)` have a point-countable `π`-base for every scattered
compact Hausdorff space `X`? -/
def TkachukScatteredCompactCpPointCountablePiBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → ScatteredSpace X →
    HasPointCountablePiBase (CpSpace X)

/-- Characterization of point-countable `π`-bases in `C_p(X)` [qagt-v35n1-p1-tkachuk, Problem 57,
p. 31; Type A (ZFC)]. For infinite Tychonoff `X`, is the sufficient condition of Theorem 6.2
necessary for `C_p(X)` to have a point-countable `π`-base? -/
def TkachukCpPointCountablePiBaseConcentratedCharacterization : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Infinite X → HasPointCountablePiBase (CpSpace X) →
    ∃ (k : ℕ → ℕ) (A : ∀ m : ℕ, Set (Fin (k m + 2) → X)),
      (⨆ m : ℕ, #(A m)) = #X ∧
      ∀ m : ℕ, Disjoint (A m) (nDiagonal X (k m + 2)) ∧
        IsConcentratedAround (A m) (nDiagonal X (k m + 2))

/-- Subspaces of `Σ`-products of first-countable spaces [qagt-v35n1-p1-tkachuk, Problem 58, p. 32;
Type A (ZFC)]. Must every Tychonoff space embedding in a `Σ`-product of first-countable spaces
have a point-countable `π`-base? -/
def TkachukSubspaceSigmaProdFirstCountablePointCountablePiBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → EmbedsInSigmaProdFirstCountable X → HasPointCountablePiBase X

/-- Topological groups in `Σ`-products of first-countable spaces [qagt-v35n1-p1-tkachuk, Problem
58, p. 32; Type A (ZFC)]. Must every Hausdorff topological group embedding in a `Σ`-product of
first-countable spaces have a point-countable `π`-base? -/
def TkachukGroupInSigmaProdFirstCountablePointCountablePiBase : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G →
    EmbedsInSigmaProdFirstCountable G → HasPointCountablePiBase G

/-- ZFC `W`-space not in a `Σ`-product of first-countable spaces [qagt-v35n1-p1-tkachuk, Problem
59, p. 32; Type C (Consistency)]. Does there exist in ZFC a Tychonoff `W`-space that does not
embed in any `Σ`-product of first-countable spaces? -/
def TkachukZfcWSpaceNotInSigmaProdFirstCountable : Prop :=
  ∃ (Z : Type) (_ : TopologicalSpace Z),
    T35Space Z ∧ IsGruenhageWSpace Z ∧ ¬ EmbedsInSigmaProdFirstCountable Z

/-- Compact continuous images of `C_p(K)` for `|K| ≤ 𝔠` [qagt-v35n1-p1-tkachuk, Problem 60, p. 34;
Type C (Consistency)]. If `K` is compact Hausdorff with `#K ≤ 𝔠`, must every compact Hausdorff
continuous image of `C_p(K)` be metrizable in ZFC? -/
def TkachukCompactCardLeCCpCompactImageMetrizable : Prop :=
  ∀ (K L : Type) [TopologicalSpace K] [TopologicalSpace L] (f : CpSpace K → L),
    CompactSpace K → T2Space K → #K ≤ 𝔠 →
    CompactSpace L → T2Space L → Continuous f → Surjective f → MetrizableSpace L

/-- Compact images of `C_p(K)` for first-countable compacta [qagt-v35n1-p1-tkachuk, Problem 61, p.
34; Type C (Consistency)]. If `K` is a first-countable compact Hausdorff space, must every compact
Hausdorff continuous image of `C_p(K)` be metrizable in ZFC? -/
def TkachukFirstCountableCompactCpCompactImageMetrizable : Prop :=
  ∀ (K L : Type) [TopologicalSpace K] [TopologicalSpace L] (f : CpSpace K → L),
    CompactSpace K → T2Space K → FirstCountableTopology K →
    CompactSpace L → T2Space L → Continuous f → Surjective f → MetrizableSpace L

/-- Compact images of `C_p(K)` for countably tight compacta [qagt-v35n1-p1-tkachuk, Problem 61, p.
34; Type C (Consistency)]. If `K` is compact Hausdorff of countable tightness, must every compact
Hausdorff continuous image of `C_p(K)` be metrizable in ZFC? -/
def TkachukCountablyTightCompactCpCompactImageMetrizable : Prop :=
  ∀ (K L : Type) [TopologicalSpace K] [TopologicalSpace L] (f : CpSpace K → L),
    CompactSpace K → T2Space K → CountablyTightSpace K →
    CompactSpace L → T2Space L → Continuous f → Surjective f → MetrizableSpace L

/-- Compact images of `C_p(K)` for hereditarily separable compacta [qagt-v35n1-p1-tkachuk, Problem
62, p. 34; Type C (Consistency)]. If `K` is a hereditarily separable compactum, must every compact
Hausdorff continuous image of `C_p(K)` be metrizable in ZFC? -/
def TkachukHereditarilySeparableCompactCpCompactImageMetrizable : Prop :=
  ∀ (K L : Type) [TopologicalSpace K] [TopologicalSpace L] (f : CpSpace K → L),
    CompactSpace K → T2Space K → HereditarilySeparableSpace K →
    CompactSpace L → T2Space L → Continuous f → Surjective f → MetrizableSpace L

/-- Compact images of `C_p(K)` for compact LOTS [qagt-v35n1-p1-tkachuk, Problem 63, p. 34; Type A
(ZFC)]. If `K` is a compact LOTS, must every compact Hausdorff continuous image of `C_p(K)` be
metrizable? -/
def TkachukCompactLotsCpCompactImageMetrizable : Prop :=
  ∀ (K L : Type) [TopologicalSpace K] [TopologicalSpace L] (f : CpSpace K → L),
    CompactSpace K → T2Space K → IsLots K →
    CompactSpace L → T2Space L → Continuous f → Surjective f → MetrizableSpace L

/-- Compact images of `C_p(K)` for scattered compacta [qagt-v35n1-p1-tkachuk, Problem 64, p. 35;
Type A (ZFC)]. If `K` is scattered compact Hausdorff, must every compact Hausdorff continuous
image of `C_p(K)` be metrizable? -/
def TkachukScatteredCompactCpCompactImageMetrizable : Prop :=
  ∀ (K L : Type) [TopologicalSpace K] [TopologicalSpace L] (f : CpSpace K → L),
    CompactSpace K → T2Space K → ScatteredSpace K →
    CompactSpace L → T2Space L → Continuous f → Surjective f → MetrizableSpace L

/-- Compact images of Lindelöf `C_p(X)` [qagt-v35n1-p1-tkachuk, Problem 65, p. 35; Type A (ZFC)].
If `C_p(X)` is Lindelöf, must every compact Hausdorff continuous image of `C_p(X)` be metrizable? -/
def TkachukCpLindelofCompactImageMetrizable : Prop :=
  ∀ (X L : Type) [TopologicalSpace X] [TopologicalSpace L] (f : CpSpace X → L),
    T35Space X → LindelofSpace (CpSpace X) →
    CompactSpace L → T2Space L → Continuous f → Surjective f → MetrizableSpace L

/-- Compact images of `C_p(X)` for Lindelöf `P`-spaces [qagt-v35n1-p1-tkachuk, Problem 66, p. 35;
Type A (ZFC)]. If `X` is a Lindelöf Tychonoff `P`-space, must every compact Hausdorff continuous
image of `C_p(X)` be metrizable? -/
def TkachukLindelofPSpaceCpCompactImageMetrizable : Prop :=
  ∀ (X L : Type) [TopologicalSpace X] [TopologicalSpace L] (f : CpSpace X → L),
    T35Space X → LindelofSpace X → IsPSpace X →
    CompactSpace L → T2Space L → Continuous f → Surjective f → MetrizableSpace L

/-- Compact images of `C_p(X)` for hereditarily Lindelöf spaces [qagt-v35n1-p1-tkachuk, Problem
67, p. 35; Type C (Consistency)]. If `X` is hereditarily Lindelöf Tychonoff, must every compact
Hausdorff continuous image of `C_p(X)` be metrizable in ZFC? -/
def TkachukHereditarilyLindelofCpCompactImageMetrizable : Prop :=
  ∀ (X L : Type) [TopologicalSpace X] [TopologicalSpace L] (f : CpSpace X → L),
    T35Space X → HereditarilyLindelofSpace X →
    CompactSpace L → T2Space L → Continuous f → Surjective f → MetrizableSpace L

/-- Condensation of `C_p(D_{ω₁})` onto a compactum [qagt-v35n1-p1-tkachuk, Problem 68, p. 36; Type
C (Consistency)]. Does `C_p(D_{ω₁})` admit a continuous bijection onto a compact Hausdorff space
in ZFC? -/
def TkachukZfcCpDiscreteOmegaOneCondensesCompact : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K) (f : (OrdinalCombinatorics.OmegaOne → ℝ) → K),
    CompactSpace K ∧ T2Space K ∧ Continuous f ∧ Bijective f

/-- Condensation of `C_p(βℕ)` onto a compactum [qagt-v35n1-p1-tkachuk, Problem 69, p. 36; Type A
(ZFC)]. Does `C_p(βℕ)` admit a continuous bijection onto a compact Hausdorff space? -/
def TkachukCpBetaNatCondensesCompact : Prop :=
  ∃ (K : Type) (_ : TopologicalSpace K) (f : CpSpace (StoneCech ℕ) → K),
    CompactSpace K ∧ T2Space K ∧ Continuous f ∧ Bijective f

/-- Separability from condensing Lindelöf `C_p(X)` onto `σ`-compact [qagt-v35n1-p1-tkachuk,
Problem 70, p. 36; Type A (ZFC)]. If `C_p(X)` is Lindelöf and condenses onto a `σ`-compact
Tychonoff space, must `X` be separable? -/
def TkachukCpLindelofCondensesSigmaCompactSeparable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : CpSpace X → Y),
    T35Space X → LindelofSpace (CpSpace X) →
    T35Space Y → SigmaCompactSpace Y → Continuous f → Bijective f → SeparableSpace X

/-- `σ`-compact images of `C_p(K)` for Eberlein compacta [qagt-v35n1-p1-tkachuk, Problem 71, p.
36; Type A (ZFC)]. If `K` is Eberlein compact and `C_p(K)` maps continuously onto a `σ`-compact
Tychonoff space `Y`, must `Y` have a countable network? -/
def TkachukEberleinCpOntoSigmaCompactCosmic : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y] (f : CpSpace K → Y),
    CompactSpace K → T2Space K → EberleinCompactSpace K →
    T35Space Y → SigmaCompactSpace Y → Continuous f → Surjective f →
    HasCountableNetwork Y

/-- `σ`-compact images of `C_p(K)` for Corson compacta [qagt-v35n1-p1-tkachuk, Problem 72, p. 36;
Type A (ZFC)]. If `K` is Corson compact and `C_p(K)` maps continuously onto a `σ`-compact
Tychonoff space `Y`, must `Y` have a countable network? -/
def TkachukCorsonCpOntoSigmaCompactCosmic : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y] (f : CpSpace K → Y),
    CompactSpace K → T2Space K → CorsonCompactSpace K →
    T35Space Y → SigmaCompactSpace Y → Continuous f → Surjective f →
    HasCountableNetwork Y

/-- `σ`-compact images of `C_p(K)` for perfectly normal compacta [qagt-v35n1-p1-tkachuk, Problem
73, p. 36; Type A (ZFC)]. If `K` is a perfectly normal compactum and `C_p(K)` maps continuously
onto a `σ`-compact Tychonoff space `Y`, must `Y` have a countable network? -/
def TkachukPerfectlyNormalCompactCpOntoSigmaCompactCosmic : Prop :=
  ∀ (K Y : Type) [TopologicalSpace K] [TopologicalSpace Y] (f : CpSpace K → Y),
    CompactSpace K → T2Space K → PerfectlyNormalSpace K →
    T35Space Y → SigmaCompactSpace Y → Continuous f → Surjective f →
    HasCountableNetwork Y

/-- `d`-separability of `C_p(X)` from `iw(X) ≤ s(X)` [qagt-v35n1-p1-tkachuk, Problem 74, p. 37;
Type A (ZFC)]. Does `iw(X) ≤ s(X)` imply `C_p(X)` is `d`-separable? -/
def TkachukIWeightLeSpreadImpliesCpDSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → topIWeight X ≤ topSpread X → IsDSeparable (CpSpace X)

/-- `d`-separability of `C_p(X)` from its square [qagt-v35n1-p1-tkachuk, Problem 75, p. 38; Type A
(ZFC)]. Does `d`-separability of `C_p(X) × C_p(X)` imply `d`-separability of `C_p(X)`? -/
def TkachukCpSquareDSeparableImpliesCpDSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsDSeparable (CpSpace X × CpSpace X) → IsDSeparable (CpSpace X)

/-- Hereditary `d`-separability of `C_p(X)` for Gul'ko spaces [qagt-v35n1-p1-tkachuk, Problem 76,
p. 38; Type A (ZFC)]. If `C_p(X)` is a Lindelöf `Σ`-space, must every subspace of `C_p(X)` be
`d`-separable? -/
def TkachukGulkoSpaceCpHereditarilyDSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsLindelofSigmaSpace (CpSpace X) →
    ∀ Y : Set (CpSpace X), IsDSeparable Y

/-- `d`-separability jump from `X^2016` to `X^2017` [qagt-v35n1-p1-tkachuk, Problem 77, p. 39;
Type A (ZFC)]. Does there exist a Tychonoff space `X` such that `X^{2016}` is not `d`-separable
while `X^{2017}` is `d`-separable? -/
def TkachukPower2016NotDSeparablePower2017DSeparable : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ ¬ IsDSeparable (Fin 2016 → X) ∧ IsDSeparable (Fin 2017 → X)

/-- Oscillating `d`-separability at powers `2016, 2017, 2018` [qagt-v35n1-p1-tkachuk, Problem 77,
p. 39; Type A (ZFC)]. Does there exist a Tychonoff space `X` such that `X^{2017}` is `d`-separable
while `X^{2016}` and `X^{2018}` are not? -/
def TkachukPower2017DSeparable2016And2018Not : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ ¬ IsDSeparable (Fin 2016 → X) ∧
    IsDSeparable (Fin 2017 → X) ∧ ¬ IsDSeparable (Fin 2018 → X)

/-- Converse of `ω`-embedding for splittable spaces [qagt-v35n1-p1-tkachuk, Problem 78, p. 39;
Type A (ZFC)]. If `C_p(X)` `ω`-embeds in a compact Hausdorff space, must `X` be cleavable over `ℕ
→ ℝ`? -/
def TkachukCpOmegaEmbeddedInCompactImpliesSplittable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∃ (K : Type) (_ : TopologicalSpace K) (e : CpSpace X → K),
      CompactSpace K ∧ T2Space K ∧ IsEmbedding e ∧ IsOmegaEmbedded (range e)) →
    IsCleavableOver X (ℕ → ℝ)

/-- Compacta with `C_p(X)` `ω`-embedded in a compactum [qagt-v35n1-p1-tkachuk, Problem 79, p. 40;
Type C (Consistency)]. If `X` is compact Hausdorff and `C_p(X)` `ω`-embeds in a compactum, must
`X` be metrizable in ZFC? -/
def TkachukCompactCpOmegaEmbeddedInCompactMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∃ (K : Type) (_ : TopologicalSpace K) (e : CpSpace X → K),
      CompactSpace K ∧ T2Space K ∧ IsEmbedding e ∧ IsOmegaEmbedded (range e)) →
    MetrizableSpace X

/-- Compacta with `C_p(X)` `ω`-embedded in a `σ`-compact space [qagt-v35n1-p1-tkachuk, Problem 80,
p. 40; Type C (Consistency)]. If `X` is compact Hausdorff and `C_p(X)` `ω`-embeds in a `σ`-compact
Tychonoff space, must `X` be metrizable in ZFC? -/
def TkachukCompactCpOmegaEmbeddedInSigmaCompactMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∃ (Y : Type) (_ : TopologicalSpace Y) (e : CpSpace X → Y),
      T35Space Y ∧ SigmaCompactSpace Y ∧ IsEmbedding e ∧ IsOmegaEmbedded (range e)) →
    MetrizableSpace X

/-- Lindelöf `P`-spaces with `C_p(X)` `ω`-embedded in a Lindelöf space [qagt-v35n1-p1-tkachuk,
Problem 81, p. 40; Type A (ZFC)]. If `X` is a Lindelöf Tychonoff `P`-space and `C_p(X)` `ω`-embeds
in a Lindelöf Tychonoff space, must `X` be countable? -/
def TkachukLindelofPSpaceCpOmegaEmbeddedInLindelofCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → LindelofSpace X → IsPSpace X →
    (∃ (Y : Type) (_ : TopologicalSpace Y) (e : CpSpace X → Y),
      T35Space Y ∧ LindelofSpace Y ∧ IsEmbedding e ∧ IsOmegaEmbedded (range e)) →
    Countable X

/-- Compacta with closure-preserving diagonal outer base (Corson) [qagt-v35n1-p1-tkachuk, Problem
82, p. 41; Type A (ZFC)]. If `X` is compact Hausdorff and its diagonal has a closure-preserving
outer base, must `X` be Corson compact? -/
def TkachukCompactDiagonalCpOuterBaseCorson : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    HasClosurePreservingOuterBase {p : X × X | p.1 = p.2} → CorsonCompactSpace X

/-- Compacta with closure-preserving diagonal outer base (Eberlein) [qagt-v35n1-p1-tkachuk,
Problem 83, p. 41; Type A (ZFC)]. If `X` is compact Hausdorff and its diagonal has a
closure-preserving outer base, must `X` be Eberlein compact? -/
def TkachukCompactDiagonalCpOuterBaseEberlein : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    HasClosurePreservingOuterBase {p : X × X | p.1 = p.2} → EberleinCompactSpace X

/-- Compacta with `σ`-closure-preserving diagonal outer base (Corson) [qagt-v35n1-p1-tkachuk,
Problem 84, p. 41; Type A (ZFC)]. If `X` is compact Hausdorff and its diagonal has a
`σ`-closure-preserving outer base, must `X` be Corson compact? -/
def TkachukCompactDiagonalSigmaCpOuterBaseCorson : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    HasSigmaClosurePreservingOuterBase {p : X × X | p.1 = p.2} → CorsonCompactSpace X

/-- Compacta with `σ`-closure-preserving diagonal outer base (Eberlein) [qagt-v35n1-p1-tkachuk,
Problem 85, p. 41; Type A (ZFC)]. If `X` is compact Hausdorff and its diagonal has a
`σ`-closure-preserving outer base, must `X` be Eberlein compact? -/
def TkachukCompactDiagonalSigmaCpOuterBaseEberlein : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    HasSigmaClosurePreservingOuterBase {p : X × X | p.1 = p.2} → EberleinCompactSpace X

/-- Compacta with one point of uncountable character as Japanese [qagt-v35n1-p1-tkachuk, Problem
86, p. 42; Type A (ZFC)]. If a compact Hausdorff space `X` has a unique point of uncountable
character, must `X` be Japanese? -/
def TkachukCompactUniqueUncountableCharIsJapanese : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∃! x : X, ℵ₀ < topCharacterAt X x) → IsJapaneseSpace X

/-- Eberlein compacta with one point of uncountable character as Japanese [qagt-v35n1-p1-tkachuk,
Problem 87, p. 42; Type A (ZFC)]. If an Eberlein compactum `X` has a unique point of uncountable
character, must `X` be Japanese? -/
def TkachukEberleinUniqueUncountableCharIsJapanese : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → EberleinCompactSpace X →
    (∃! x : X, ℵ₀ < topCharacterAt X x) → IsJapaneseSpace X

/-- Pseudocharacter of Japanese `C_p(X)` [qagt-v35n1-p1-tkachuk, Problem 88, p. 42; Type A (ZFC)].
If `C_p(X)` is Japanese, must `ψ(C_p(X)) ≤ ℵ₀`? -/
def TkachukCpJapaneseCountablePseudocharacter : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsJapaneseSpace (CpSpace X) → topPseudocharacter (CpSpace X) ≤ ℵ₀

/-- Cardinality bound for `X` when `C_p(X)` is Japanese [qagt-v35n1-p1-tkachuk, Problem 89, p. 42;
Type A (ZFC)]. If `C_p(X)` is Japanese, must `#X ≤ 𝔠`? -/
def TkachukCpJapaneseBaseCardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsJapaneseSpace (CpSpace X) → #X ≤ 𝔠

/-- Pseudocharacter of Japanese `C_p(X)` for Lindelöf `Σ`-spaces [qagt-v35n1-p1-tkachuk, Problem
90, p. 42; Type A (ZFC)]. If `X` is a Lindelöf `Σ`-space and `C_p(X)` is Japanese, must `ψ(C_p(X))
≤ ℵ₀`? -/
def TkachukLindelofSigmaCpJapaneseCountablePseudocharacter : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsLindelofSigmaSpace X → IsJapaneseSpace (CpSpace X) →
    topPseudocharacter (CpSpace X) ≤ ℵ₀

/-- Compactification with `σ`-discrete network in `C_p(K)` (separable) [qagt-v35n1-p1-tkachuk,
Problem 91, p. 42; Type A (ZFC)]. Does every separable Tychonoff space `X` admit a Hausdorff
compactification `K` whose `C_p(K)` has a `σ`-discrete network? -/
def TkachukSeparableCompactificationCpSigmaDiscreteNetwork : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → SeparableSpace X →
    ∃ (K : Type) (_ : TopologicalSpace K) (e : X → K),
      CompactSpace K ∧ T2Space K ∧ IsEmbedding e ∧ Dense (range e) ∧
      HasSigmaDiscreteNetwork (CpSpace K)

/-- Compactification with `σ`-discrete network in `C_p(K)` (countable) [qagt-v35n1-p1-tkachuk,
Problem 92, p. 42; Type A (ZFC)]. Does every countable Tychonoff space `X` admit a Hausdorff
compactification `K` whose `C_p(K)` has a `σ`-discrete network? -/
def TkachukCountableCompactificationCpSigmaDiscreteNetwork : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Countable X →
    ∃ (K : Type) (_ : TopologicalSpace K) (e : X → K),
      CompactSpace K ∧ T2Space K ∧ IsEmbedding e ∧ Dense (range e) ∧
      HasSigmaDiscreteNetwork (CpSpace K)

/-- Compactification with perfect `C_p(K)` (separable) [qagt-v35n1-p1-tkachuk, Problem 93, p. 43;
Type A (ZFC)]. Does every separable Tychonoff space `X` admit a Hausdorff compactification `K`
such that `C_p(K)` is perfect? -/
def TkachukSeparableCompactificationCpPerfect : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → SeparableSpace X →
    ∃ (K : Type) (_ : TopologicalSpace K) (e : X → K),
      CompactSpace K ∧ T2Space K ∧ IsEmbedding e ∧ Dense (range e) ∧
      IsPerfectTopSpace (CpSpace K)

/-- Compactification with perfect `C_p(K)` (countable) [qagt-v35n1-p1-tkachuk, Problem 94, p. 43;
Type A (ZFC)]. Does every countable Tychonoff space `X` admit a Hausdorff compactification `K`
such that `C_p(K)` is perfect? -/
def TkachukCountableCompactificationCpPerfect : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → Countable X →
    ∃ (K : Type) (_ : TopologicalSpace K) (e : X → K),
      CompactSpace K ∧ T2Space K ∧ IsEmbedding e ∧ Dense (range e) ∧
      IsPerfectTopSpace (CpSpace K)

/-- Discretely Lindelöf `C_p(X)` is Lindelöf [qagt-v35n1-p1-tkachuk, Problem 95, p. 43; Type A
(ZFC)]. If `closure D` is Lindelöf for every discrete `D ⊆ C_p(X)`, must `C_p(X)` be Lindelöf? -/
def TkachukDiscretelyLindelofCpIsLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → LindelofSpace (closure D)) →
    LindelofSpace (CpSpace X)

/-- Discretely countable pseudocharacter in `C_p(X)` [qagt-v35n1-p1-tkachuk, Problem 96, p. 43;
Type A (ZFC)]. If `ψ(closure D) ≤ ℵ₀` for every discrete `D ⊆ C_p(X)`, must `X` be separable? -/
def TkachukDiscretelyCountablePseudocharCpSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → topPseudocharacter (closure D) ≤ ℵ₀) →
    SeparableSpace X

/-- Discretely Fréchet–Urysohn `C_p(X)` is Fréchet–Urysohn [qagt-v35n1-p1-tkachuk, Problem 97, p.
43; Type A (ZFC)]. If `closure D` is Fréchet–Urysohn for every discrete `D ⊆ C_p(X)`, must
`C_p(X)` be Fréchet–Urysohn? -/
def TkachukDiscretelyFrechetCpIsFrechet : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → FrechetUrysohnSpace (closure D)) →
    FrechetUrysohnSpace (CpSpace X)

/-- Discretely `k`-space `C_p(X)` is Fréchet–Urysohn [qagt-v35n1-p1-tkachuk, Problem 98, p. 43;
Type A (ZFC)]. If `closure D` is a `k`-space for every discrete `D ⊆ C_p(X)`, must `C_p(X)` be
Fréchet–Urysohn? -/
def TkachukDiscretelyKSpaceCpIsFrechet : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → IsKSpace (closure D)) →
    FrechetUrysohnSpace (CpSpace X)

/-- Normality of discretely Lindelöf `C_p(X)` [qagt-v35n1-p1-tkachuk, Problem 99, p. 44; Type A
(ZFC)]. If `closure D` is Lindelöf for every discrete `D ⊆ C_p(X)`, must `C_p(X)` be normal? -/
def TkachukDiscretelyLindelofCpIsNormal : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → LindelofSpace (closure D)) →
    NormalSpace (CpSpace X)

/-- Realcompactness of discretely Lindelöf `C_p(X)` [qagt-v35n1-p1-tkachuk, Problem 100, p. 44;
Type A (ZFC)]. If `closure D` is Lindelöf for every discrete `D ⊆ C_p(X)`, must `C_p(X)` be
realcompact? -/
def TkachukDiscretelyLindelofCpIsRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X →
    (∀ D : Set (CpSpace X), IsDiscrete D → LindelofSpace (closure D)) →
    IsRealcompactSpace (CpSpace X)


/-! ### Source `qagt-v35n1-p49-cao` -/

/-- Di Maio–Meccariello normality problem for Wijsman hyperspaces [qagt-v35n1-p49-cao, Problems
2.1 & 2.2, p. 51; Type A (ZFC)]. For every metric space `(X, d)`, does normality of `(2^X,
T_W(d))` imply `X` is separable (equivalently `(2^X, T_W(d))` is metrizable)? -/
def CaoWijsmanNormalIffSeparableMetric : Prop :=
  ∀ (X : Type) [MetricSpace X],
    @NormalSpace (VietorisHyperspace X) (wijsmanTopology X) → SeparableSpace X

/-- Wijsman hyperspace of uniformly discrete non-separable metric spaces [qagt-v35n1-p49-cao,
Question 2.5, p. 52; Type A (ZFC)]. If `(X, d)` is uniformly discrete and non-separable, must
`(2^X, T_W(d))` fail to be normal? -/
def CaoUniformlyDiscreteNonSeparableWijsmanNonNormal : Prop :=
  ∀ (X : Type) [MetricSpace X],
    (∃ ε : ℝ, 0 < ε ∧ ∀ x y : X, x ≠ y → ε ≤ dist x y) → ¬ SeparableSpace X →
    ¬ @NormalSpace (VietorisHyperspace X) (wijsmanTopology X)

/-- Closed copy of `ω₁ × (ω₁ + 1)` in non-separable Wijsman hyperspaces [qagt-v35n1-p49-cao,
Question 2.8, p. 52; Type A (ZFC)]. If `(X, d)` is non-separable, must `(2^X, T_W(d))` contain a
closed copy of `ω₁ × (ω₁ + 1)`? -/
def CaoNonSeparableWijsmanContainsClosedOmegaOneProd : Prop :=
  ∀ (X : Type) [MetricSpace X], ¬ SeparableSpace X →
    ∃ e : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) × Set.Iic (Ordinal.omega 1 : Ordinal.{0}) →
      VietorisHyperspace X,
      @IsClosedEmbedding _ _ _ (wijsmanTopology X) e

/-- Closed copy of `ω₁ × (ω₁ + 1)` in non-normal Wijsman hyperspaces [qagt-v35n1-p49-cao, Question
2.9, p. 52; Type A (ZFC)]. If `(2^X, T_W(d))` is non-normal, must it contain a closed copy of `ω₁
× (ω₁ + 1)`? -/
def CaoNonNormalWijsmanContainsClosedOmegaOneProd : Prop :=
  ∀ (X : Type) [MetricSpace X],
    ¬ @NormalSpace (VietorisHyperspace X) (wijsmanTopology X) →
    ∃ e : Set.Iio (Ordinal.omega 1 : Ordinal.{0}) × Set.Iic (Ordinal.omega 1 : Ordinal.{0}) →
      VietorisHyperspace X,
      @IsClosedEmbedding _ _ _ (wijsmanTopology X) e

/-- Strong Choquet property of Wijsman hyperspaces of complete metrics [qagt-v35n1-p49-cao,
Question 3.9, p. 55; Type A (ZFC)]. If `X` is completely metrizable, must `(2^X, T_W(d))` be
strongly Choquet for every compatible metric `d`? -/
def CaoCompleteMetricWijsmanStronglyChoquet : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsCompletelyMetrizableSpace X →
    @IsStronglyChoquet (VietorisHyperspace X) (wijsmanTopology X)

/-- Strong `α`-favorability of Wijsman hyperspaces of complete metrics [qagt-v35n1-p49-cao,
Question 3.9, p. 55; Type A (ZFC)]. If `X` is completely metrizable, must `(2^X, T_W(d))` be
strongly `α`-favorable for every compatible metric `d`? -/
def CaoCompletelyMetrizableWijsmanStronglyAlphaFavorable : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsCompletelyMetrizableSpace X →
    @IsStronglyAlphaFavorable (VietorisHyperspace X) (wijsmanTopology X)

/-- Complete metrizability from strongly Choquet Wijsman hyperspaces [qagt-v35n1-p49-cao, Question
3.10, p. 55; Type A (ZFC)]. If `(2^X, T_W(d))` is strongly Choquet for every compatible metric `d`
on metrizable `X`, must `X` be completely metrizable? -/
def CaoWijsmanStronglyChoquetImpliesCompletelyMetrizable : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], MetrizableSpace X →
    (∀ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t →
      @IsStronglyChoquet (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@wijsmanTopology X m)) →
    IsCompletelyMetrizableSpace X

/-- Complete metrizability from strongly `α`-favorable Wijsman hyperspaces [qagt-v35n1-p49-cao,
Question 3.10, p. 55; Type A (ZFC)]. If `(2^X, T_W(d))` is strongly `α`-favorable for every
compatible metric `d` on metrizable `X`, must `X` be completely metrizable? -/
def CaoWijsmanStronglyAlphaFavorableImpliesCompletelyMetrizable : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], MetrizableSpace X →
    (∀ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t →
      @IsStronglyAlphaFavorable (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@wijsmanTopology X m)) →
    IsCompletelyMetrizableSpace X

/-- Pseudocompleteness of Wijsman hyperspaces [qagt-v35n1-p49-cao, Question 3.11, p. 55; Type A
(ZFC)]. If `(X, d)` is pseudocomplete, must `(2^X, T_W(d))` be pseudocomplete? -/
def CaoPseudocompleteWijsmanPseudocomplete : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsPseudocomplete X → @IsPseudocomplete (VietorisHyperspace X) (wijsmanTopology X)

/-- Subcompactness of Wijsman hyperspaces [qagt-v35n1-p49-cao, Question 3.11, p. 55; Type A
(ZFC)]. If `(X, d)` is subcompact, must `(2^X, T_W(d))` be subcompact? -/
def CaoSubcompactWijsmanSubcompact : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsSubcompact X → @IsSubcompact (VietorisHyperspace X) (wijsmanTopology X)

/-- Base-compactness of Wijsman hyperspaces [qagt-v35n1-p49-cao, Question 3.11, p. 55; Type A
(ZFC)]. If `(X, d)` is base-compact, must `(2^X, T_W(d))` be base-compact? -/
def CaoBaseCompactWijsmanBaseCompact : Prop :=
  ∀ (X : Type) [MetricSpace X],
    IsBaseCompact X → @IsBaseCompact (VietorisHyperspace X) (wijsmanTopology X)

/-- Baire Wijsman hyperspace from Baire finite powers [qagt-v35n1-p49-cao, Question 4.4, p. 56;
Type A (ZFC)]. If `(X, d)` is a metric space with `Fin n → X` Baire for all `n : ℕ`, must `(2^X,
T_W(d))` be Baire? -/
def CaoAllFinitePowersBaireWijsmanBaire : Prop :=
  ∀ (X : Type) [MetricSpace X],
    (∀ n : ℕ, BaireSpace (Fin n → X)) →
    @BaireSpace (VietorisHyperspace X) (wijsmanTopology X)

/-- Zsilinszky's Baire Wijsman hyperspace problem [qagt-v35n1-p49-cao, Question 4.5, p. 56; Type A
(ZFC)]. Must `(2^X, T_W(d))` be Baire for every Baire metric space `(X, d)`? -/
def CaoZsilinszkyBaireMetricWijsmanBaire : Prop :=
  ∀ (X : Type) [MetricSpace X],
    BaireSpace X → @BaireSpace (VietorisHyperspace X) (wijsmanTopology X)

/-- Baireness of `X` from Baireness of all Wijsman hyperspaces [qagt-v35n1-p49-cao, Question 4.7,
p. 56; Type A (ZFC)]. If `(2^X, T_W(d))` is Baire for every compatible metric `d` on metrizable
`X`, must `X` be Baire? -/
def CaoZsilinszkyAllWijsmanBaireImpliesBaire : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], MetrizableSpace X →
    (∀ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t →
      @BaireSpace (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@wijsmanTopology X m)) →
    BaireSpace X

/-- Baire Vietoris hyperspace from Baire Wijsman hyperspaces [qagt-v35n1-p49-cao, Question 4.8, p.
56; Type A (ZFC)]. If `(2^X, T_W(d))` is Baire for every compatible metric `d` on metrizable `X`,
must `(2^X, T_V)` be Baire? -/
def CaoZsilinszkyAllWijsmanBaireImpliesVietorisBaire : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], MetrizableSpace X →
    (∀ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t →
      @BaireSpace (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@wijsmanTopology X m)) →
    BaireSpace (VietorisHyperspace X)

/-- Baire Wijsman hyperspaces from Baire Vietoris hyperspace [qagt-v35n1-p49-cao, Question 4.9, p.
56; Type A (ZFC)]. If `(2^X, T_V)` is Baire for metrizable `X`, must `(2^X, T_W(d))` be Baire for
every compatible metric `d`? -/
def CaoZsilinszkyVietorisBaireImpliesAllWijsmanBaire : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], MetrizableSpace X →
    BaireSpace (VietorisHyperspace X) →
    ∀ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t →
      @BaireSpace (@VietorisHyperspace X m.toUniformSpace.toTopologicalSpace)
        (@wijsmanTopology X m)


/-! ### Source `qagt-v35n2-p77-megaritis` -/

/-- Compact metric spaces of limit transfinite `ind` with full kernel [qagt-v35n2-p77-megaritis,
Question 2.8, p. 79; Type A (ZFC)]. For every countable limit ordinal `α`, does there exist a
compact metrizable space `Z` with `ind(Z) = α` and `K(Z) = Z`? -/
def MegaritisPasynkovCompactMetricLimitIndFullKernel : Prop :=
  ∀ α : Ordinal.{0}, 0 < α → α < Ordinal.omega 1 → (∀ β < α, β + 1 < α) →
    ∃ (Z : Type) (_ : TopologicalSpace Z),
      CompactSpace Z ∧ MetrizableSpace Z ∧
      TransfiniteSmallIndEq α Z ∧ dimKernelTransfinite α Z = univ

/-- Compact space with prescribed `ind` and `|K(X)|` [qagt-v35n2-p77-megaritis, Question 2.18, p.
81; Type A (ZFC)]. For every ordinal `α` and nonzero cardinal `ν`, does there exist a compact
`T₀`-space `X` with `ind(X) = α` and `#(K(X)) = ν`? -/
def MegaritisCompactPrescribedIndAndKernelCard : Prop :=
  ∀ (α : Ordinal.{0}) (ν : Cardinal.{0}), 1 ≤ ν →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T0Space X ∧
      TransfiniteSmallIndEq α X ∧ #(dimKernelTransfinite α X) = ν

/-- Universal `T₀`-space with `w ≤ τ`, `ind ≤ n`, and `K(X) = X` [qagt-v35n2-p77-megaritis,
Question 5.3(1), p. 85; Type A (ZFC)]. For `n : ℕ` and infinite `τ`, does there exist a universal
`T₀`-space with `w(X) ≤ τ`, `ind(X) ≤ n`, and `K(X) = X`? -/
def MegaritisUniversalT0WeightTauIndLeNFullKernel : Prop :=
  ∀ (n : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      T0Space T ∧ topWeight T ≤ τ ∧ SmallInductiveDimLe n T ∧
      (∃ m ≤ n, SmallIndEq m T ∧ dimKernelNat m T = univ) ∧
      ∀ (X : Type) [TopologicalSpace X],
        T0Space X → topWeight X ≤ τ → SmallInductiveDimLe n X →
        (∃ m ≤ n, SmallIndEq m X ∧ dimKernelNat m X = univ) →
        ∃ e : X → T, IsEmbedding e

/-- Universal `T₀`-space with `w ≤ τ`, `ind ≤ n`, and dense `K(X)` [qagt-v35n2-p77-megaritis,
Question 5.3(2), p. 85; Type A (ZFC)]. For `n : ℕ` and infinite `τ`, does there exist a universal
`T₀`-space with `w(X) ≤ τ`, `ind(X) ≤ n`, and `Dense (K(X))`? -/
def MegaritisUniversalT0WeightTauIndLeNDenseKernel : Prop :=
  ∀ (n : ℕ) (τ : Cardinal.{0}), ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      T0Space T ∧ topWeight T ≤ τ ∧ SmallInductiveDimLe n T ∧
      (∃ m ≤ n, SmallIndEq m T ∧ Dense (dimKernelNat m T)) ∧
      ∀ (X : Type) [TopologicalSpace X],
        T0Space X → topWeight X ≤ τ → SmallInductiveDimLe n X →
        (∃ m ≤ n, SmallIndEq m X ∧ Dense (dimKernelNat m X)) →
        ∃ e : X → T, IsEmbedding e

/-- Universal `T₀`-space with `w ≤ τ`, `ind ≤ n`, and `|K(X)| ≤ ν` [qagt-v35n2-p77-megaritis,
Question 5.3(3), p. 85; Type A (ZFC)]. For `n : ℕ`, infinite `τ`, and cardinal `ν`, does there
exist a universal `T₀`-space with `w(X) ≤ τ`, `ind(X) ≤ n`, and `#(K(X)) ≤ ν`? -/
def MegaritisUniversalT0WeightTauIndLeNBoundedKernel : Prop :=
  ∀ (n : ℕ) (τ ν : Cardinal.{0}), ℵ₀ ≤ τ → 1 ≤ ν →
    ∃ (T : Type) (_ : TopologicalSpace T),
      T0Space T ∧ topWeight T ≤ τ ∧ SmallInductiveDimLe n T ∧
      (∃ m ≤ n, SmallIndEq m T ∧ #(dimKernelNat m T) ≤ ν) ∧
      ∀ (X : Type) [TopologicalSpace X],
        T0Space X → topWeight X ≤ τ → SmallInductiveDimLe n X →
        (∃ m ≤ n, SmallIndEq m X ∧ #(dimKernelNat m X) ≤ ν) →
        ∃ e : X → T, IsEmbedding e

/-- Universal `T₀`-space with limit `ind = α` and `K(X) = ∅` [qagt-v35n2-p77-megaritis, Question
5.4, p. 85; Type A (ZFC)]. For every nonzero limit ordinal `α` and infinite `τ`, is there a
universal `T₀`-space with `w(X) ≤ τ`, `ind(X) = α`, and `K(X) = ∅`? -/
def MegaritisUniversalT0WeightTauLimitIndEmptyKernel : Prop :=
  ∀ (α : Ordinal.{0}) (τ : Cardinal.{0}),
    0 < α → (∀ β < α, β + 1 < α) → ℵ₀ ≤ τ →
    ∃ (T : Type) (_ : TopologicalSpace T),
      T0Space T ∧ topWeight T ≤ τ ∧ TransfiniteSmallIndEq α T ∧
      dimKernelTransfinite α T = ∅ ∧
      ∀ (X : Type) [TopologicalSpace X],
        T0Space X → topWeight X ≤ τ → TransfiniteSmallIndEq α X →
        dimKernelTransfinite α X = ∅ → ∃ e : X → T, IsEmbedding e

/-- `F_σ`-ness of the dimensional kernel for weight `> ℵ₀` [qagt-v35n2-p77-megaritis, Question
5.6, p. 86; Type A (ZFC)]. If `w(X) > ℵ₀` and `ind(X) = n ≥ 1`, must `K(X)` be an `F_σ`-subset of
`X`? -/
def MegaritisUnmetrizableWeightGtAlephZeroKernelFSigma : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (n : ℕ),
    1 ≤ n → ℵ₀ < topWeight X → SmallIndEq n X → IsFSigmaSet (dimKernelNat n X)

/-- `k`-weakly `n`-dimensional separable metrizable spaces [qagt-v35n2-p77-megaritis, Question
5.9, p. 86; Type A (ZFC)]. For `1 < k ≤ n`, does there exist a `k`-weakly `n`-dimensional
separable metrizable space? -/
def MegaritisIliadisKWeaklyNDimSeparableMetric : Prop :=
  ∀ k n : ℕ, 1 < k → k ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X),
      SeparableSpace X ∧ MetrizableSpace X ∧ IsKWeaklyNDim k n X

/-- `k`-weakly `n`-dimensional topological spaces [qagt-v35n2-p77-megaritis, Question 5.9, p. 86;
Type A (ZFC)]. For `1 < k ≤ n`, does there exist a `k`-weakly `n`-dimensional space? -/
def MegaritisIliadisKWeaklyNDimSpace : Prop :=
  ∀ k n : ℕ, 1 < k → k ≤ n →
    ∃ (X : Type) (_ : TopologicalSpace X), IsKWeaklyNDim k n X


/-! ### Source `qagt-v35n2-p89-a-v` -/

/-- Preimage of a Dugundji compactum in `G/H` (`H` normal) [qagt-v35n2-p89-a-v, Problem 5.1, pp.
95–96; Type A (ZFC)]. If `H` is a compact normal subgroup of a Hausdorff group `G` and `F ⊆ G/H`
is Dugundji compact, must `q⁻¹(F)` be Dugundji compact? -/
def ArhangelskiiQuotientPreimageDugundjiNormal : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G)
    (Q : Type) [TopologicalSpace Q] (q : G → Q),
    IsTopologicalGroup G → T2Space G → IsCompact (H : Set G) → H.Normal →
    Topology.IsQuotientMap q → (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    ∀ F : Set Q, IsDugundjiCompact F → IsDugundjiCompact (q ⁻¹' F : Set G)

/-- Preimage of a Dugundji compactum in `G/H` (`H` compact) [qagt-v35n2-p89-a-v, Problem 5.1, p.
96; Type A (ZFC)]. If `H` is a compact subgroup of a Hausdorff group `G` and `F ⊆ G/H` is Dugundji
compact, must `q⁻¹(F)` be Dugundji compact? -/
def ArhangelskiiQuotientPreimageDugundjiGeneral : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G)
    (Q : Type) [TopologicalSpace Q] (q : G → Q),
    IsTopologicalGroup G → T2Space G → IsCompact (H : Set G) →
    Topology.IsQuotientMap q → (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    ∀ F : Set Q, IsDugundjiCompact F → IsDugundjiCompact (q ⁻¹' F : Set G)

/-- Image of a Dugundji compactum under `G → G/H` [qagt-v35n2-p89-a-v, Problem 5.2, p. 96; Type A
(ZFC)]. If `H` is a compact subgroup of a Hausdorff group `G` and `F ⊆ G` is Dugundji compact,
must `q '' F` be Dugundji compact? -/
def ArhangelskiiQuotientImageDugundjiCompact : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G)
    (Q : Type) [TopologicalSpace Q] (q : G → Q),
    IsTopologicalGroup G → T2Space G → IsCompact (H : Set G) →
    Topology.IsQuotientMap q → (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    ∀ F : Set G, IsDugundjiCompact F → IsDugundjiCompact (q '' F : Set Q)

/-- Homogeneous Dugundji compacta as `G_δ`-subspaces of groups [qagt-v35n2-p89-a-v, Problem 5.3,
p. 96; Type A (ZFC)]. Does every homogeneous Dugundji compactum embed as a `G_δ`-subspace of some
Hausdorff topological group? -/
def ArhangelskiiHomogeneousDugundjiAsGDeltaInGroup : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsDugundjiCompact X → IsHomogeneousSpace X →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G) (e : X → G),
      IsTopologicalGroup G ∧ T2Space G ∧ IsEmbedding e ∧ IsGδ (range e)

/-- Metrizability of `G/H` from countable tightness at a point in a compactification
[qagt-v35n2-p89-a-v, Problem 5.5, p. 96; Type C (Consistency)]. If `B` is a compactification of
`G/H` (`H` compact) with countable tightness at some `a ∈ G/H`, must `G/H` be metrizable in ZFC? -/
def ArhangelskiiCosetSpaceCompactificationCountableTightnessMetrizable : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G)
    (Q : Type) [TopologicalSpace Q] (q : G → Q),
    IsTopologicalGroup G → T2Space G → IsCompact (H : Set G) →
    Topology.IsQuotientMap q → (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    ∀ (B : Type) [TopologicalSpace B] (e : Q → B),
      CompactSpace B → T2Space B → IsEmbedding e → Dense (range e) →
      (∃ a : Q, ∀ A : Set B, e a ∈ closure A →
        ∃ C ⊆ A, C.Countable ∧ e a ∈ closure C) →
      MetrizableSpace Q

/-- Coincidence of `dim`, `ind`, `Ind` for Lindelöf `p`-groups [qagt-v35n2-p89-a-v, Problem 5.7,
p. 97; Type A (ZFC)]. For every Lindelöf `p`-group `G` and `n : ℕ`, do `CoveringDimLe n G`,
`SmallInductiveDimLe n G`, and `LargeInductiveDimLe n G` coincide? -/
def ArhangelskiiLindelofPGroupDimEqIndEqLargeInd : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (n : ℕ),
    IsTopologicalGroup G → T2Space G → LindelofSpace G → IsParacompactPSpace G →
    (CoveringDimLe n G ↔ SmallInductiveDimLe n G) ∧
    (SmallInductiveDimLe n G ↔ LargeInductiveDimLe n G)

/-- Coincidence of `dim`, `ind`, `Ind` for Čech-complete Lindelöf groups [qagt-v35n2-p89-a-v,
Problem 5.8, p. 97; Type A (ZFC)]. For every Čech-complete Lindelöf Hausdorff topological group
`G` and `n : ℕ`, do `dim`, `ind`, and `Ind` coincide? -/
def ArhangelskiiCechCompleteLindelofGroupDimEqIndEqLargeInd : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (n : ℕ),
    IsTopologicalGroup G → T2Space G → LindelofSpace G → IsCechComplete G →
    (CoveringDimLe n G ↔ SmallInductiveDimLe n G) ∧
    (SmallInductiveDimLe n G ↔ LargeInductiveDimLe n G)

/-- Covering dimension inequality `dim(G/H) ≤ dim(G)` [qagt-v35n2-p89-a-v, Problem 5.9, p. 97;
Type A (ZFC)]. For every Hausdorff group `G` and compact subgroup `H`, does `dim(G) ≤ n` imply
`dim(G/H) ≤ n`? -/
def ArhangelskiiCosetSpaceCompactSubgroupDimLe : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G)
    (Q : Type) [TopologicalSpace Q] (q : G → Q) (n : ℕ),
    IsTopologicalGroup G → T2Space G → IsCompact (H : Set G) →
    Topology.IsQuotientMap q → (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    CozeroCoveringDimLe n G → CozeroCoveringDimLe n Q

/-- Small inductive dimension inequality `ind(G/H) ≤ ind(G)` [qagt-v35n2-p89-a-v, Problem 5.9, p.
97; Type A (ZFC)]. For every Hausdorff group `G` and compact subgroup `H`, does `ind(G) ≤ n` imply
`ind(G/H) ≤ n`? -/
def ArhangelskiiCosetSpaceCompactSubgroupSmallIndLe : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G)
    (Q : Type) [TopologicalSpace Q] (q : G → Q) (n : ℕ),
    IsTopologicalGroup G → T2Space G → IsCompact (H : Set G) →
    Topology.IsQuotientMap q → (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    SmallInductiveDimLe n G → SmallInductiveDimLe n Q

/-- Large inductive dimension inequality `Ind(G/H) ≤ Ind(G)` [qagt-v35n2-p89-a-v, Problem 5.9, p.
97; Type A (ZFC)]. For every normal Hausdorff group `G` and compact subgroup `H`, does `Ind(G) ≤
n` imply `Ind(G/H) ≤ n`? -/
def ArhangelskiiCosetSpaceCompactSubgroupLargeIndLe : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G)
    (Q : Type) [TopologicalSpace Q] (q : G → Q) (n : ℕ),
    IsTopologicalGroup G → T2Space G → NormalSpace G → IsCompact (H : Set G) →
    Topology.IsQuotientMap q → (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    LargeInductiveDimLe n G → LargeInductiveDimLe n Q

/-- `dim(G/H) ≤ dim(G)` for second-countable groups [qagt-v35n2-p89-a-v, Problem 5.10, p. 97; Type
A (ZFC)]. For every second-countable Hausdorff group `G` and compact subgroup `H`, does `dim(G) ≤
n` imply `dim(G/H) ≤ n`? -/
def ArhangelskiiSecondCountableGroupCompactSubgroupDimLe : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G)
    (Q : Type) [TopologicalSpace Q] (q : G → Q) (n : ℕ),
    IsTopologicalGroup G → T2Space G → SecondCountableTopology G → IsCompact (H : Set G) →
    Topology.IsQuotientMap q → (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    CoveringDimLe n G → CoveringDimLe n Q

/-- `dim(F) ≤ dim(q⁻¹(F))` for compact `F ⊆ G/H` [qagt-v35n2-p89-a-v, Problem 5.11, p. 97; Type A
(ZFC)]. For every compact subset `F` of a coset space `G/H` (`H` compact), does `dim(q⁻¹(F)) ≤ n`
imply `dim(F) ≤ n`? -/
def ArhangelskiiCosetSpaceCompactSubsetDimLePreimage : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (H : Subgroup G)
    (Q : Type) [TopologicalSpace Q] (q : G → Q) (n : ℕ),
    IsTopologicalGroup G → T2Space G → IsCompact (H : Set G) →
    Topology.IsQuotientMap q → (∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) →
    ∀ F : Set Q, IsCompact F → CoveringDimLe n (q ⁻¹' F : Set G) → CoveringDimLe n F

/-- Every compactum as image of a homogeneous compactum of equal weight [qagt-v35n2-p89-a-v,
Problem 6.5, p. 98; Type A (ZFC)]. Is every nonempty compact Hausdorff space `X` a continuous
image of a homogeneous compactum `H` with `w(H) = w(X)`? -/
def ArhangelskiiEveryCompactumImageOfHomogeneousSameWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X →
    ∃ (H : Type) (_ : TopologicalSpace H) (f : H → X),
      CompactSpace H ∧ T2Space H ∧ IsHomogeneousSpace H ∧
      topWeight H = topWeight X ∧ Continuous f ∧ Surjective f

/-- Compacta of cellularity `≤ 𝔠` as images of homogeneous compacta [qagt-v35n2-p89-a-v, Problem
6.6, p. 99; Type A (ZFC)]. Is every nonempty compact Hausdorff space `X` with `c(X) ≤ 𝔠` a
continuous image of some homogeneous compactum? -/
def ArhangelskiiCompactCellularityLeCImageOfHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X → topCellularity X ≤ 𝔠 →
    ∃ (H : Type) (_ : TopologicalSpace H) (f : H → X),
      CompactSpace H ∧ T2Space H ∧ IsHomogeneousSpace H ∧ Continuous f ∧ Surjective f

/-- `ω₁ + 1` as a continuous image of a homogeneous compactum [qagt-v35n2-p89-a-v, p. 99; Type A
(ZFC)]. Does there exist a homogeneous compact Hausdorff space mapping continuously onto `Set.Iic
ω₁`? -/
def ArhangelskiiOmegaOneSuccImageOfHomogeneous : Prop :=
  ∃ (H : Type) (_ : TopologicalSpace H)
    (f : H → Set.Iic (Ordinal.omega 1 : Ordinal.{0})),
    CompactSpace H ∧ T2Space H ∧ IsHomogeneousSpace H ∧ Continuous f ∧ Surjective f

/-- `βℕ` as a continuous image of a homogeneous compactum [qagt-v35n2-p89-a-v, p. 99; Type A
(ZFC)]. Does there exist a homogeneous compact Hausdorff space mapping continuously onto
`StoneCech ℕ`? -/
def ArhangelskiiBetaNatImageOfHomogeneous : Prop :=
  ∃ (H : Type) (_ : TopologicalSpace H) (f : H → StoneCech ℕ),
    CompactSpace H ∧ T2Space H ∧ IsHomogeneousSpace H ∧ Continuous f ∧ Surjective f

/-- Convergent sequences in infinite compact coset spaces [qagt-v35n2-p89-a-v, Problem 6.7, p. 99;
Type A (ZFC)]. Must every infinite compact coset space contain a nontrivial convergent sequence? -/
def ArhangelskiiInfiniteCompactCosetSpaceConvergentSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → IsCompactCosetSpace X → HasNontrivialConvergentSequence X

/-- Cellularity bound `c(X) ≤ 𝔠` for compact coset spaces [qagt-v35n2-p89-a-v, Problem 6.8, p. 99;
Type A (ZFC)]. Does every compact coset space satisfy `c(X) ≤ 𝔠`? -/
def ArhangelskiiCompactCosetSpaceCellularityLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsCompactCosetSpace X → topCellularity X ≤ 𝔠

/-- Every compactum as image of a compact coset space [qagt-v35n2-p89-a-v, Problem 6.9, p. 99;
Type A (ZFC)]. Is every nonempty compact Hausdorff space `X` a continuous image of some compact
coset space? -/
def ArhangelskiiEveryCompactumImageOfCosetSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X →
    ∃ (Q : Type) (_ : TopologicalSpace Q) (f : Q → X),
      IsCompactCosetSpace Q ∧ Continuous f ∧ Surjective f

/-- Homogeneous compacta as images of compact coset spaces [qagt-v35n2-p89-a-v, Problem 6.10, p.
99; Type A (ZFC)]. Is every nonempty homogeneous compactum a continuous image of some compact
coset space? -/
def ArhangelskiiHomogeneousCompactImageOfCosetSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X → IsHomogeneousSpace X →
    ∃ (Q : Type) (_ : TopologicalSpace Q) (f : Q → X),
      IsCompactCosetSpace Q ∧ Continuous f ∧ Surjective f

/-- Homogeneous compacta as retracts of compact coset spaces [qagt-v35n2-p89-a-v, Problem 6.10, p.
99; Type A (ZFC)]. Does every nonempty homogeneous compactum embed as a retract of some compact
coset space? -/
def ArhangelskiiHomogeneousCompactRetractOfCosetSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X → IsHomogeneousSpace X →
    ∃ (Q : Type) (_ : TopologicalSpace Q) (e : X → Q) (r : Q → X),
      IsCompactCosetSpace Q ∧ IsEmbedding e ∧ Continuous r ∧ ∀ x : X, r (e x) = x

/-- Homogeneous compacta as factors of compact coset spaces [qagt-v35n2-p89-a-v, Problem 6.11, p.
99; Type A (ZFC)]. For every homogeneous compactum `X`, does there exist a nonempty compactum `Y`
such that `X × Y` is a compact coset space? -/
def ArhangelskiiHomogeneousCompactProductIsCosetSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → IsHomogeneousSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsCompactCosetSpace (X × Y)

/-- Zero-dimensional compacta as factors of homogeneous compacta [qagt-v35n2-p89-a-v, Problem
6.12, p. 99; Type A (ZFC)]. For every zero-dimensional compact Hausdorff space `X`, does there
exist a nonempty compactum `Y` such that `X × Y` is homogeneous? -/
def ArhangelskiiZeroDimCompactProductHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → ZeroDimensionalSpace X →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (X × Y)

/-- One-point compactification of uncountable discrete space as homogeneous factor
[qagt-v35n2-p89-a-v, Problem 6.13, p. 100; Type A (ZFC)]. For uncountable discrete `D`, does there
exist a nonempty compactum `Y` such that `OnePoint D × Y` is homogeneous? -/
def ArhangelskiiOnePointUncountableDiscreteProductHomogeneous : Prop :=
  ∀ (D : Type) [TopologicalSpace D], DiscreteTopology D → ¬ Countable D →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      Nonempty Y ∧ CompactSpace Y ∧ T2Space Y ∧ IsHomogeneousSpace (OnePoint D × Y)

/-- Homogeneous compacta as images of zero-dimensional homogeneous compacta [qagt-v35n2-p89-a-v,
Problem 6.14, p. 100; Type A (ZFC)]. Is every nonempty homogeneous compactum a continuous image of
a zero-dimensional homogeneous compactum? -/
def ArhangelskiiHomogeneousCompactImageOfZeroDimHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X → IsHomogeneousSpace X →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (f : Z → X),
      CompactSpace Z ∧ T2Space Z ∧ ZeroDimensionalSpace Z ∧
      IsHomogeneousSpace Z ∧ Continuous f ∧ Surjective f


/-! ### Source `qagt-v36n1-p1-buzyakova` -/

/-- Conjugacy of strictly increasing fixed-point-free homeos on subgroups of `ℝ`
[qagt-v36n1-p1-buzyakova, Question 1.1, pp. 1–2; Type A (ZFC)]. Is every strictly increasing
fixed-point-free self-homeomorphism of a subgroup `G ⊆ ℝ` topologically conjugate to a shift in
`G`? -/
def BuzyakovaWestSubgroupRealsMonotonicHomeoConjugateShift : Prop :=
  ∀ G : Set ℝ, (0 : ℝ) ∈ G → (∀ x ∈ G, ∀ y ∈ G, x + y ∈ G) → (∀ x ∈ G, -x ∈ G) →
    ∀ f : G ≃ₜ G, StrictMono (fun x : G => (f x).val) → (∀ x : G, f x ≠ x) →
      ∃ (t : G ≃ₜ G) (a : G), ∀ x : G, (t (f x)).val = (t x).val + a.val

/-- Conjugacy of single-fixed-point involutions on subgroups of `ℝ` [qagt-v36n1-p1-buzyakova,
Question 1.3, p. 2; Type A (ZFC)]. Is every self-homeomorphism involution of a subgroup `G ⊆ ℝ`
with a unique fixed point conjugate to `x ↦ -x`? -/
def BuzyakovaWestSubgroupRealsInvolutionConjugateNegation : Prop :=
  ∀ G : Set ℝ, (0 : ℝ) ∈ G → (∀ x ∈ G, ∀ y ∈ G, x + y ∈ G) → (∀ x ∈ G, -x ∈ G) →
    ∀ f : G ≃ₜ G, (∀ x : G, f (f x) = x) → (∃! x : G, f x = x) →
      ∃ t : G ≃ₜ G, ∀ x : G, (t (f x)).val = -(t x).val

/-- Anderson's Involution Conjecture: `I^∞` implies `ℝ^∞` [qagt-v36n1-p1-buzyakova, Question 1.4,
p. 3; Type A (ZFC)]. Does Anderson's Involution Conjecture for `[-1, 1]^ω` imply Anderson's
Involution Conjecture for `ℝ^ω`? -/
def BuzyakovaWestAndersonInvolutionCubeImpliesRealPower : Prop :=
  (∀ α : (ℕ → Set.Icc (-1 : ℝ) 1) ≃ₜ (ℕ → Set.Icc (-1 : ℝ) 1),
    (∀ x, α (α x) = x) → (∃! x, α x = x) →
    ∃ t : (ℕ → Set.Icc (-1 : ℝ) 1) ≃ₜ (ℕ → Set.Icc (-1 : ℝ) 1),
      ∀ x n, (t (α x) n).val = -(t x n).val) →
  ∀ β : (ℕ → ℝ) ≃ₜ (ℕ → ℝ),
    (∀ x, β (β x) = x) → (∃! x, β x = x) →
    ∃ t : (ℕ → ℝ) ≃ₜ (ℕ → ℝ), ∀ x n, t (β x) n = -(t x n)


/-! ### Source `qagt-v36n2-p69-bella` -/

/-- Cardinality bound `|X| ≤ 2^{χ(X)}` for `H`-Lindelöf spaces [qagt-v36n2-p69-bella, Question
3.1, p. 72; Type A (ZFC)]. Does every `H`-Lindelöf Hausdorff space `X` satisfy `#X ≤ 2 ^ max ℵ₀
(topCharacter X)`? -/
def BellaHLindelofCardLeTwoPowCharacter : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsHLindelof X → #X ≤ (2 : Cardinal.{0}) ^ max ℵ₀ (topCharacter X)

/-- `H`-Lindelöf extension of a discrete space preserving size and character
[qagt-v36n2-p69-bella, Question 3.2, p. 72; Type A (ZFC)]. Does every infinite `H`-Lindelöf space
`X` embed as `Y \ D` in an `H`-Lindelöf extension `Y` with dense discrete `D`, `#Y = #X`, and
`χ(Y) = χ(X)`? -/
def BellaHLindelofRemainderOfDiscreteSameCardAndChar : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → IsHLindelof X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      IsHLindelof Y ∧ IsEmbedding e ∧ Dense (range e)ᶜ ∧ IsDiscrete (range e)ᶜ ∧
      #Y = #X ∧ topCharacter Y = topCharacter X

/-- Countable `u`-Lindelöf degree for `H`-Lindelöf spaces [qagt-v36n2-p69-bella, Question 3.3, p.
72; Type A (ZFC)]. Does every open cover of an `H`-Lindelöf space `X` contain a countable
`u`-cover? -/
def BellaHLindelofULindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsHLindelof X →
    ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ IsUCover 𝒱

/-- Carlson–Porter assignment Lindelöfness for `H`-Lindelöf spaces [qagt-v36n2-p69-bella, Question
3.3, p. 72; Type A (ZFC)]. Does every `H`-Lindelöf space `X` admit a convergent open ultrafilter
assignment `α` with `L̂_α(X) ≤ ℵ₀`? -/
def BellaHLindelofSomeAssignmentLindelof : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsHLindelof X →
    ∃ α : X → Set (Set X),
      (∀ x, IsOpenUltrafilter (α x) ∧ OpenUltrafilterConvergesTo (α x) x) ∧
      ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
        ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ∀ x : X, ∃ V ∈ 𝒱, V ∈ α x

/-- Cardinality of `H`-closed sequential spaces with `ψ_c ≤ 𝔠` [qagt-v36n2-p69-bella, Question
4.1, p. 73; Type A (ZFC)]. If `X` is `H`-closed, sequential, and `ψ_c(X) ≤ 𝔠`, must `#X ≤ 𝔠`? -/
def BellaHClosedSequentialClosedPseudocharCardLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsHClosedSpace X → SequentialSpace X → topClosedPseudocharacter X ≤ 𝔠 → #X ≤ 𝔠

/-- Closed pseudocharacter of almost hereditarily Lindelöf Hausdorff spaces [qagt-v36n2-p69-bella,
Question 5.1, p. 75; Type A (ZFC)]. If `X` is Hausdorff and almost hereditarily Lindelöf, must
`ψ_c(X) ≤ 𝔠`? -/
def BellaAlmostHereditarilyLindelofClosedPseudocharLeC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → IsAlmostHereditarilyLindelof X → topClosedPseudocharacter X ≤ 𝔠

/-- Cardinality bound for chains with `L · F_c · ψ ≤ κ` [qagt-v36n2-p69-bella, Question 6.1, p.
76; Type A (ZFC)]. If a Hausdorff space `X` is an increasing chain union of `X_i` with `L(X_i) ·
F_c(X_i) · ψ(X_i) ≤ κ` (infinite `κ`), must `#X ≤ 2^κ`? -/
def BellaChainUnionLindelofCFreePseudocharCardBound : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (κ : Cardinal.{0})
    (ι : Type) [LinearOrder ι] [WellFoundedLT ι] (S : ι → Set X),
    T2Space X → ℵ₀ ≤ κ → Monotone S → (⋃ i, S i = univ) →
    (∀ i, topLindelofDegree (S i) ≤ κ ∧ topCFreeSequenceNumber (S i) ≤ κ ∧
      topPseudocharacter (S i) ≤ κ) →
    #X ≤ (2 : Cardinal.{0}) ^ κ

/-- Inequality `ψ_c(X) ≤ lL(X) · ψ(X)` for Hausdorff spaces [qagt-v36n2-p69-bella, Question 7.1,
p. 77; Type A (ZFC)]. Does every Hausdorff space `X` satisfy `ψ_c(X) ≤ max ℵ₀ (lL(X) * ψ(X))`? -/
def BellaHausdorffClosedPseudocharLeLinearLindelofPseudochar : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X →
    topClosedPseudocharacter X ≤
      max ℵ₀ (topLinearLindelofDegree X * topPseudocharacter X)

/-- Closure size bound from `lL(X) · ψ(X) ≤ κ` [qagt-v36n2-p69-bella, Question 7.2, p. 77; Type A
(ZFC)]. In a Hausdorff space `X` with `lL(X) · ψ(X) ≤ κ` (infinite `κ`), must `#(closure A) ≤ 2^κ`
whenever `#A ≤ κ`? -/
def BellaHausdorffLinearLindelofPseudocharClosureCardBound : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}),
    T2Space X → ℵ₀ ≤ κ →
    topLinearLindelofDegree X ≤ κ → topPseudocharacter X ≤ κ →
    ∀ A : Set X, #A ≤ κ → #(closure A) ≤ (2 : Cardinal.{0}) ^ κ


/-! ### Source `qagt-v38n1-p1-gutev` -/

/-- Selections for compact-off-a-section l.s.c. maps on CWN spaces [qagt-v38n1-p1-gutev, Questions
1 & 2, p. 5; Type A (ZFC)]. On collectionwise normal `X`, if l.s.c. `Φ : X → F_c(E)` into Banach
`E` has `Φ(x)` compact whenever `0 ∉ Φ(x)`, must `Φ` have a continuous selection? -/
def GutevCwnBanachLscCompactOffContinuousMapSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x)) →
      (∀ x, (0 : E) ∉ Φ x → IsCompact (Φ x)) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Extending partial selection off `{x | 0 ∈ φ(x)}` on CWN spaces [qagt-v38n1-p1-gutev, Question
3, p. 6; Type A (ZFC)]. On collectionwise normal `X`, if l.s.c. `φ : X → F_c(E)` into Banach `E`
has a continuous selection on `{x | 0 ∉ φ(x)}`, must `φ` have a continuous selection on `X`? -/
def GutevCwnBanachLscPartialSelectionOffZeroExtends : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ φ : X → Set E, IsLowerSemicontinuousMulti φ →
      (∀ x, (φ x).Nonempty ∧ IsClosed (φ x) ∧ IsRealConvex (φ x)) →
      (∃ g : ({x : X | (0 : E) ∉ φ x} : Set X) → E,
        Continuous g ∧ ∀ x, g x ∈ φ x.val) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ φ x

/-- PF-normal selection from a global map selecting off zero [qagt-v38n1-p1-gutev, Question 4, p.
6; Type A (ZFC)]. On PF-normal `X`, if l.s.c. `φ : X → F_c(E)` into Banach `E` admits continuous
`h : X → E` with `h(x) ∈ φ(x)` whenever `0 ∉ φ(x)`, must `φ` have a continuous selection? -/
def GutevPfNormalBanachLscGlobalMapOffZeroSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    IsPfNormal X → CompleteSpace E →
    ∀ (φ : X → Set E) (h : X → E), IsLowerSemicontinuousMulti φ →
      (∀ x, (φ x).Nonempty ∧ IsClosed (φ x) ∧ IsRealConvex (φ x)) →
      Continuous h → (∀ x, (0 : E) ∉ φ x → h x ∈ φ x) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ φ x

/-- Exact selection from `ε`-selections on CWN spaces [qagt-v38n1-p1-gutev, Question 5, p. 8; Type
A (ZFC)]. On collectionwise normal `X`, if l.s.c. `Φ : X → F_c(E)` into Banach `E` has a
continuous `ε`-selection for every `ε > 0`, must `Φ` have a continuous selection? -/
def GutevCwnBanachLscApproxSelectionsImplySelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x)) →
      (∀ ε : ℝ, 0 < ε → ∃ g : X → E, Continuous g ∧ ∀ x, ∃ y ∈ Φ x, dist (g x) y < ε) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Selection within l.s.c. radius `η(x)` on CWN spaces [qagt-v38n1-p1-gutev, Question 6, p. 10;
Type A (ZFC)]. For l.s.c. `Φ : X → C_c'(E)` on CWN `X`, l.s.c. `η : X → (0, ∞)`, and continuous
`η`-selection `g`, must `Φ` have a continuous selection `f` with `dist (f x) (g x) ≤ η x`? -/
def GutevCwnBanachLscLscEtaApproxSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ (Φ : X → Set E) (η : X → ℝ) (g : X → E),
      IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x) ∧
        (IsCompact (Φ x) ∨ Φ x = univ)) →
      (∀ x, 0 < η x) → IsLowerSemicontinuousReal η →
      Continuous g → (∀ x, ∃ y ∈ Φ x, dist (g x) y < η x) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x ∧ dist (f x) (g x) ≤ η x

/-- Selections for l.s.c. maps continuous off compact values [qagt-v38n1-p1-gutev, Question 7, p.
15; Type A (ZFC)]. On CWN `X`, if l.s.c. `Φ : X → F_c(E)` into Banach `E` is u.s.c. at every point
where `Φ(p)` is noncompact, must `Φ` have a continuous selection? -/
def GutevCwnBanachLscContinuousOffCompactValuesSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x)) →
      (∀ p, ¬ IsCompact (Φ p) → ∀ U : Set E, IsOpen U → Φ p ⊆ U →
        ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ ∀ x ∈ V, Φ x ⊆ U) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Refined selection for densely compact-valued continuous-off-compact maps [qagt-v38n1-p1-gutev,
Question 8, p. 16; Type A (ZFC)]. Under Question 7 with `{p | IsCompact (Φ p)}` dense in `X`, must
`Φ` have a continuous selection? -/
def GutevCwnBanachLscContinuousOffDenseCompactValuesSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x)) →
      Dense {p : X | IsCompact (Φ p)} →
      (∀ p, ¬ IsCompact (Φ p) → ∀ U : Set E, IsOpen U → Φ p ⊆ U →
        ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ ∀ x ∈ V, Φ x ⊆ U) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Selections for densely compact-valued l.s.c. maps on CWN spaces [qagt-v38n1-p1-gutev, Question
9, p. 16; Type A (ZFC)]. On CWN `X`, if l.s.c. `Φ : X → F_c(E)` into Banach `E` has `{p |
IsCompact (Φ p)}` dense, must `Φ` have a continuous selection? -/
def GutevCwnBanachLscDenselyCompactValuedSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x)) →
      Dense {p : X | IsCompact (Φ p)} →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Selection extension property on CWN spaces [qagt-v38n1-p1-gutev, Question 10, p. 16; Type A
(ZFC)]. If l.s.c. `Φ : X → F_c(E)` on CWN `X` admits a continuous selection, must every continuous
selection on a closed subset `A ⊆ X` extend to a continuous selection on `X`? -/
def GutevCwnBanachLscSelectionExtensionFromClosed : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x)) →
      (∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x) →
      ∀ (A : Set X) (g : A → E), IsClosed A → Continuous g → (∀ a : A, g a ∈ Φ a.val) →
        ∃ f : X → E, Continuous f ∧ (∀ x, f x ∈ Φ x) ∧ ∀ a : A, f a.val = g a

/-- Nedev–Valov problem on CWN selections into CIP families [qagt-v38n1-p1-gutev, Question 14, p.
18; Type A (ZFC)]. If `ℒ ⊆ F_c(E)` contains `C_c'(E)` and every decreasing sequence in `ℒ` has
nonempty intersection, must every l.s.c. `Φ : X → ℒ` on CWN `X` have a continuous selection? -/
def GutevNedevValovCwnBanachDecreasingIntersectionFamilySelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ ℒ : Set (Set E),
      (∀ S ∈ ℒ, S.Nonempty ∧ IsClosed S ∧ IsRealConvex S) →
      (∀ S : Set E, S.Nonempty → IsClosed S → IsRealConvex S →
        (IsCompact S ∨ S = univ) → S ∈ ℒ) →
      (∀ F : ℕ → Set E, (∀ n, F n ∈ ℒ) → Antitone F → (⋂ n, F n).Nonempty) →
      ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ → (∀ x, Φ x ∈ ℒ) →
        ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Choban–Gutev–Nedev conjecture for reflexive Banach spaces [qagt-v38n1-p1-gutev, Question 15,
p. 19; Type A (ZFC)]. On every countably paracompact collectionwise normal space `X`, must every
l.s.c. `Φ : X → F_c(E)` into a reflexive Banach space `E` have a continuous selection? -/
def GutevChobanNedevReflexiveBanachSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → CountablyParacompactSpace X → IsCollectionwiseNormal X →
    IsReflexiveBanach E →
    ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x)) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Weak `θ`-covers in countably paracompact CWN spaces [qagt-v38n1-p1-gutev, Question 16, p. 21;
Type A (ZFC)]. Does every weak `θ`-cover of a countably paracompact collectionwise normal
Hausdorff space admit a locally finite open refinement? -/
def GutevCountablyParacompactCwnWeakThetaCoverLocallyFiniteRefinement : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → CountablyParacompactSpace X → IsCollectionwiseNormal X →
    ∀ 𝒰 : Set (Set X), IsWeakThetaCover 𝒰 →
      ∃ (ι : Type) (V : ι → Set X),
        LocallyFinite V ∧ (∀ i, IsOpen (V i) ∧ ∃ U ∈ 𝒰, V i ⊆ U) ∧ ⋃ i, V i = univ

/-- Choban–Gutev–Nedev conjecture for `ℓ^p(A)` (`1 < p < ∞, p ≠ 2`) [qagt-v38n1-p1-gutev, Question
17, p. 23; Type A (ZFC)]. On countably paracompact CWN `X`, must every l.s.c. `Φ : X →
F_c(ℓ^p(A))` (`1 < p < ∞, p ≠ 2`) have a continuous selection? -/
def GutevCountablyParacompactCwnLpSelection : Prop :=
  ∀ (X A : Type) [TopologicalSpace X] (p : ENNReal) [Fact (1 ≤ p)],
    T2Space X → CountablyParacompactSpace X → IsCollectionwiseNormal X →
    1 < p → p < ⊤ → p ≠ 2 →
    let E := lp (fun _ : A => ℝ) p
    ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsRealConvex (Φ x)) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Weakening `equi-LC^n in Y` to `equi-LC^n` in Theorem 5.6 [qagt-v38n1-p1-gutev, Question 18, p.
25; Type A (ZFC)]. Does Michael's ANR selection theorem remain valid when `{Φ(x) : x ∈ Z}` is
assumed only `equi-LC^n`? -/
def GutevMichaelEquiLCnAnrSelectionNeighborhoodExtension : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (n : ℕ),
    ParacompactSpace X → T2Space X → IsCompletelyMetrizableSpace Y → IsAnrMetric Y →
    ∀ (Z : Set X) (Φ : X → Set Y), RelDimLe (n + 1) Z →
      IsLowerSemicontinuousMulti Φ → (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x)) →
      (∀ x, x ∉ Z → Φ x = univ) → IsEquiLCn n (Φ '' Z) → HasSnep Φ

/-- Michael's weak deformation retract selection theorem with relative dimension
[qagt-v38n1-p1-gutev, Question 20, p. 28; Type A (ZFC)]. Does Theorem 5.11 remain valid when
`dim(X) ≤ n + 1` is weakened to `dim_X(X \ A) ≤ n + 1`? -/
def GutevMichaelWeakDeformationRetractRelativeDimSelection : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y] (n : ℕ),
    ParacompactSpace X → T2Space X → CompleteSpace Y →
    ∀ (A : Set X) (r : X × unitInterval → X),
      IsClosed A → RelDimLe (n + 1) Aᶜ →
      Continuous r → (∀ x, r (x, 1) = x) → (∀ x, r (x, 0) ∈ A) → (∀ a ∈ A, r (a, 0) = a) →
      ∀ (Φ : X → Set Y) (g : A → Y),
        IsHausdorffContinuousMulti Φ → (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x)) →
        IsUniformlyEquiLCn n (range Φ) → Continuous g → (∀ a : A, g a ∈ Φ a.val) →
        ∃ f : X → Y, Continuous f ∧ (∀ x, f x ∈ Φ x) ∧ ∀ a : A, f a.val = g a

/-- Selections on strongly countable-dimensional spaces [qagt-v38n1-p1-gutev, Question 21, p. 30;
Type A (ZFC)]. For strongly countable-dimensional paracompact `X` and complete metric `Y`, must
every l.s.c. uniformly `equi-LC^ω` aspherical map `Φ : X → F(Y)` have a continuous selection? -/
def GutevStronglyCountableDimUniformEquiLCOmegaSelection : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y],
    ParacompactSpace X → T2Space X → IsStronglyCountableDimensional X → CompleteSpace Y →
    ∀ Φ : X → Set Y, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsAsphericalSet (Φ x)) →
      IsUniformlyEquiLCOmega (range Φ) →
      ∃ f : X → Y, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Selections on paracompact `C`-spaces for uniformly `equi-LC^ω` maps [qagt-v38n1-p1-gutev,
Question 22, p. 31; Type A (ZFC)]. For a paracompact `C`-space `X` and complete metric `Y`, must
every l.s.c. uniformly `equi-LC^ω` aspherical map `Φ : X → F(Y)` have a continuous selection? -/
def GutevCSpaceUniformEquiLCOmegaSelection : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y],
    ParacompactSpace X → T2Space X → IsCSpace X → CompleteSpace Y →
    ∀ Φ : X → Set Y, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsAsphericalSet (Φ x)) →
      IsUniformlyEquiLCOmega (range Φ) →
      ∃ f : X → Y, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Selections on paracompact `C`-spaces for uniformly `equi-LAE` maps [qagt-v38n1-p1-gutev,
Question 23, p. 31; Type A (ZFC)]. For a paracompact `C`-space `X` and complete metric `Y`, must
every l.s.c. uniformly `equi-LAE` `AE`-valued map `Φ : X → F(Y)` have a continuous selection? -/
def GutevCSpaceUniformEquiLaeSelection : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y],
    ParacompactSpace X → T2Space X → IsCSpace X → CompleteSpace Y →
    ∀ Φ : X → Set Y, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsAeMetric (Φ x)) →
      IsUniformlyEquiLae (range Φ) →
      ∃ f : X → Y, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Pixley's uniformly `equi-(L)` selection problem [qagt-v38n1-p1-gutev, Question 24, p. 32; Type
A (ZFC)]. On paracompact `X` into complete metric `Y`, must every l.s.c. uniformly `equi-(L)`
`AE`-valued map `Φ : X → F(Y)` have a continuous selection? -/
def GutevPixleyParacompactUniformEquiLSelection : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [MetricSpace Y],
    ParacompactSpace X → T2Space X → CompleteSpace Y →
    ∀ Φ : X → Set Y, IsLowerSemicontinuousMulti Φ →
      (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧ IsAeMetric (Φ x)) →
      IsUniformlyEquiL (range Φ) →
      ∃ f : X → Y, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Repovš–Semenov characterization of `C`-spaces via `G_δ`-selections [qagt-v38n1-p1-gutev,
Question 26, p. 34; Type A (ZFC)]. If paracompact `X` has Michael's selection property for all
`G_δ`-subsets of Banach spaces, must `X` be a `C`-space? -/
def GutevRepovsSemenovGDeltaSelectionImpliesCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    ParacompactSpace X → T2Space X →
    (∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E], CompleteSpace E →
      ∀ Y : Set E, IsGδ Y →
        ∀ Φ : X → Set Y, IsLowerSemicontinuousMulti Φ →
          (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧
            IsRealConvex ((Subtype.val : Y → E) '' Φ x)) →
          ∃ f : X → Y, Continuous f ∧ ∀ x, f x ∈ Φ x) →
    IsCSpace X

/-- CWN selections into `C_c'(Y)` for convex `G_δ`-subsets `Y` [qagt-v38n1-p1-gutev, Question 27,
p. 35; Type A (ZFC)]. On CWN `X`, for a convex `G_δ`-subset `Y` of Banach `E`, must every l.s.c.
`Φ : X → C_c'(Y)` have a continuous selection? -/
def GutevCwnConvexGDeltaCompactOrFullSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → CompleteSpace E →
    ∀ Y : Set E, IsRealConvex Y → IsGδ Y →
      ∀ Φ : X → Set Y, IsLowerSemicontinuousMulti Φ →
        (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧
          IsRealConvex ((Subtype.val : Y → E) '' Φ x) ∧
          (IsCompact (Φ x) ∨ Φ x = univ)) →
        ∃ f : X → Y, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- CWN `C`-space selections into `C_c'(Y)` for convex `G_δ` `Y` [qagt-v38n1-p1-gutev, Question
28, p. 35; Type A (ZFC)]. On a CWN `C`-space `X`, must every l.s.c. `Φ : X → C_c'(Y)` into a
convex `G_δ`-subset `Y` of a Banach space have a continuous selection? -/
def GutevCwnCSpaceConvexGDeltaCompactOrFullSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    T2Space X → IsCollectionwiseNormal X → IsCSpace X → CompleteSpace E →
    ∀ Y : Set E, IsRealConvex Y → IsGδ Y →
      ∀ Φ : X → Set Y, IsLowerSemicontinuousMulti Φ →
        (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧
          IsRealConvex ((Subtype.val : Y → E) '' Φ x) ∧
          (IsCompact (Φ x) ∨ Φ x = univ)) →
        ∃ f : X → Y, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- `G_δ`-selections on countable-dimensional paracompact spaces [qagt-v38n1-p1-gutev, Question
29, p. 35; Type A (ZFC)]. On countable-dimensional paracompact `X`, must every l.s.c. `Φ : X →
F_c(Y)` into a convex `G_δ`-subset `Y` of a Banach space have a continuous selection? -/
def GutevCountableDimParacompactConvexGDeltaSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    ParacompactSpace X → T2Space X → IsCountableDimCovering X → CompleteSpace E →
    ∀ Y : Set E, IsRealConvex Y → IsGδ Y →
      ∀ Φ : X → Set Y, IsLowerSemicontinuousMulti Φ →
        (∀ x, (Φ x).Nonempty ∧ IsClosed (Φ x) ∧
          IsRealConvex ((Subtype.val : Y → E) '' Φ x)) →
        ∃ f : X → Y, Continuous f ∧ ∀ x, f x ∈ Φ x

/-- Disjoint usco selections characterizing metrizable `C`-spaces [qagt-v38n1-p1-gutev, Question
30, p. 36; Type A (ZFC)]. If every l.s.c. perfect-compact-valued map from metrizable `X` into any
metrizable `Y` admits two disjoint usco selections, must `X` be a `C`-space? -/
def GutevDisjointUscoSelectionsImplyCSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], MetrizableSpace X →
    (∀ (Y : Type) [TopologicalSpace Y], MetrizableSpace Y →
      ∀ Φ : X → Set Y, IsLowerSemicontinuousMulti Φ →
        (∀ x, (Φ x).Nonempty ∧ IsCompact (Φ x) ∧ IsCrowdedSpace (Φ x)) →
        ∃ ψ₁ ψ₂ : X → Set Y,
          IsUscMulti ψ₁ ∧ IsUscMulti ψ₂ ∧
          (∀ x, (ψ₁ x).Nonempty ∧ IsCompact (ψ₁ x) ∧ ψ₁ x ⊆ Φ x) ∧
          (∀ x, (ψ₂ x).Nonempty ∧ IsCompact (ψ₂ x) ∧ ψ₂ x ⊆ Φ x) ∧
          ∀ x, Disjoint (ψ₁ x) (ψ₂ x)) →
    IsCSpace X

/-- Michael's `0`-avoiding selection for codimension-1 subspaces [qagt-v38n1-p1-gutev, Question
32, p. 37; Type A (ZFC)]. On paracompact `X`, must every l.s.c. field of closed codimension-`1`
subspaces of an infinite-dimensional Banach space `E` admit a nowhere-zero continuous selection? -/
def GutevMichaelCodimensionOneZeroAvoidingSelection : Prop :=
  ∀ (X E : Type) [TopologicalSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E],
    ParacompactSpace X → T2Space X → CompleteSpace E → IsInfiniteDimRealSpace E →
    ∀ Φ : X → Set E, IsLowerSemicontinuousMulti Φ →
      (∀ x, ∃ L : E →L[ℝ] ℝ, L ≠ 0 ∧ Φ x = {y : E | L y = 0}) →
      ∃ f : X → E, Continuous f ∧ ∀ x, f x ∈ Φ x ∧ f x ≠ 0


/-! ### Source `qagt-v39n1-p1-kashimoto` -/

/-- Uniform approximation of locally Lipschitz maps by locally delta-convex maps
[qagt-v39n1-p1-kashimoto, Question 1, p. 2; Type A (ZFC)]. On an open convex subset `C` of an
infinite-dimensional normed space `X`, can every locally Lipschitz `f : C → ℝ` be uniformly
approximated by locally delta-convex functions? -/
def KashimotoOpenConvexLocallyLipschitzApproxLocallyDeltaConvex : Prop :=
  ∀ (X : Type) [NormedAddCommGroup X] [NormedSpace ℝ X],
    IsInfiniteDimRealSpace X →
    ∀ C : Set X, IsOpen C → IsRealConvex C →
      ∀ f : C → ℝ, IsLocallyLipschitzReal f →
        ∀ ε : ℝ, 0 < ε →
          ∃ g : C → ℝ, IsLocallyDeltaConvex C g ∧ ∀ x : C, |f x - g x| < ε

/-- Uniform approximation of continuous maps by locally delta-convex maps
[qagt-v39n1-p1-kashimoto, Question 2, p. 2; Type A (ZFC)]. On a convex subset `C` of a real normed
space `X`, can every continuous `f : C → ℝ` be uniformly approximated by locally delta-convex
functions? -/
def KashimotoConvexContinuousApproxLocallyDeltaConvex : Prop :=
  ∀ (X : Type) [NormedAddCommGroup X] [NormedSpace ℝ X],
    ∀ C : Set X, IsRealConvex C →
      ∀ f : C → ℝ, Continuous f →
        ∀ ε : ℝ, 0 < ε →
          ∃ g : C → ℝ, IsLocallyDeltaConvex C g ∧ ∀ x : C, |f x - g x| < ε

end TopologyByExample.OpenProblems.QagtPartQ2

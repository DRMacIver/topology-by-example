/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt

/-!
# Open Problems from Pearl (2003), *Problems from Topology Proceedings* (Part 1)

This module exhaustively formalizes the remaining genuinely open pure-topology problems from
Elliott Pearl (ed.), *Problems from Topology Proceedings* (`arXiv:math/0312456`, Topology Atlas,
2003), Part 1:
* **Contributed Problems in *Topology Proceedings* (1976–2003)** (Sections A–Y, edited by
  Peter J. Nyikos and John C. Mayer),
* **Classic Problems** (Peter J. Nyikos, *Classic Problems* I–VIII and *25 Years Later*), and
* **New Classic Problems** (Z. Balogh, S. W. Davis, A. Dow, P. J. Nyikos, F. D. Tall, and
  S. Watson).

Excluded are:
* every problem marked solved in Pearl's notes or definitively resolved between 2003 and 2026
  (such as Moore's 2006 ZFC L-space, Hoehn's 2011 span-zero counterexample, Hoehn–Oversteegen's
  2016 classification of homogeneous plane continua, Malliaris–Shelah's 2016 `𝔭 = 𝔱`, Dow's
  2014 nontrivial copy of `ℕ*`, Hrušák–Ramos-García's 2020 resolution of Malykhin's problem,
  Hrušák–van Mill–Ramos-García–Shelah's 2021 resolution of van Douwen's group problem, Reńska's
  rigid hereditarily indecomposable continua, Dikranjan–Shakhmatov's 1998 characterization of
  pseudocompact abelian groups, and Tomita's finite-power countably compact free abelian groups);
* manifold, algebraic-topology, geometric-topology, and fractal-analysis problems; and
* problems already formalized in the existing 744-problem catalogue.

Auxiliary predicates are declared as `abbrev` so that every `def` in this module corresponds
one-to-one with a curated open problem. Every statement is purely definitional with explicit
separation and nontriviality hypotheses, zero postulates, and zero incomplete proofs.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.SetTheory
open TopologyByExample.SelectionPrinciples TopologyByExample.OpenProblems
open scoped Cardinal

namespace TopologyByExample.OpenProblems.PearlTopologyProceedings1

universe u v

/-! ### Auxiliary Pure-Topology Predicates (`abbrev`) -/

/-- A topological space `X` is a *LOTS* if its topology is the order topology of a linear order. -/
abbrev IsLots (X : Type u) [t : TopologicalSpace X] : Prop :=
  ∃ o : LinearOrder X, @OrderTopology X t o.toPreorder

/-- A topological space `X` is *perfect* if every closed subset is a `G_δ` set. -/
abbrev IsPerfectTopSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → IsGδ F

/-- A topological space `X` is *basically disconnected* if the closure of every cozero set is
open. -/
abbrev IsBasicallyDisconnected (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ U : Set X, IsCozeroSet U → IsOpen (closure U)

/-- A topological space `X` has a *Noetherian base* if it admits a topological basis containing
no infinite strictly ascending chain of sets. -/
abbrev HasNoetherianBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ¬ ∃ f : ℕ → Set X, (∀ n, f n ∈ B) ∧ ∀ n, f n ⊂ f (n + 1)

/-- A family `ℱ` of sets is *Noetherian of subinfinite rank* if it contains no infinite strictly
ascending chain and every infinite pairwise incomparable subfamily has empty intersection. -/
abbrev IsNoetherianSubinfRank {X : Type u} (ℱ : Set (Set X)) : Prop :=
  (¬ ∃ f : ℕ → Set X, (∀ n, f n ∈ ℱ) ∧ ∀ n, f n ⊂ f (n + 1)) ∧
    ∀ 𝒢 ⊆ ℱ, 𝒢.Infinite → (∀ A ∈ 𝒢, ∀ B ∈ 𝒢, A ≠ B → ¬ A ⊆ B) → ⋂₀ 𝒢 = ∅

/-- A topological space `X` is a *`wrb`-space* (Grabner) if every point has a local open base
that is a countable union of Noetherian collections of subinfinite rank. -/
abbrev IsWrbSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ ℬ : ℕ → Set (Set X),
    (∀ n, IsNoetherianSubinfRank (ℬ n) ∧ ∀ U ∈ ℬ n, IsOpen U ∧ x ∈ U) ∧
    ∀ W : Set X, IsOpen W → x ∈ W → ∃ n, ∃ U ∈ ℬ n, U ⊆ W

/-- A topological space `X` is *submetacompact* (`θ`-refinable) if every open cover admits a
sequence of open refinements such that every point lies in finitely many members of at least one
refinement. -/
abbrev IsSubmetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 n = univ) ∧
      ∀ x : X, ∃ n, {V ∈ 𝒱 n | x ∈ V}.Finite

/-- A topological space `X` is *weakly submetacompact* (weakly `θ`-refinable) if every open cover
has an open refinement `⋃ n, 𝒱 n` such that every point lies in finitely many, and at least one,
members of some `𝒱 n`. -/
abbrev IsWeaklySubmetacompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, ∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
      (⋃ n, ⋃₀ 𝒱 n) = univ ∧
      ∀ x : X, ∃ n, {V ∈ 𝒱 n | x ∈ V}.Nonempty ∧ {V ∈ 𝒱 n | x ∈ V}.Finite

/-- A topological space `X` is *`δθ`-refinable* (submeta-Lindelöf) if every open cover admits a
sequence of open refinements such that every point lies in countably many members of at least one
refinement. -/
abbrev IsDeltaThetaRefinable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ 𝒱 : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 n = univ) ∧
      ∀ x : X, ∃ n, {V ∈ 𝒱 n | x ∈ V}.Countable

/-- A topological space `X` is *quasi-developable* if there is a sequence `(𝒢 n)` of open
families such that for every `x ∈ U` open, some `𝒢 n` has a member containing `x` and
`starPoint x (𝒢 n) ⊆ U`. -/
abbrev IsQuasiDevelopable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ 𝒢 : ℕ → Set (Set X),
    (∀ n, ∀ U ∈ 𝒢 n, IsOpen U) ∧
    ∀ x U, IsOpen U → x ∈ U → ∃ n, (∃ V ∈ 𝒢 n, x ∈ V) ∧ starPoint x (𝒢 n) ⊆ U

/-- A topological space `X` is *semi-stratifiable* if there is a `g`-function `g : ℕ → X → Set X`
of open neighborhoods such that `x ∈ g n (s n)` for all `n` implies `s n → x`. -/
abbrev IsSemiStratifiable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ g : ℕ → X → Set X, (∀ n x, IsOpen (g n x) ∧ x ∈ g n x) ∧
    ∀ (x : X) (s : ℕ → X), (∀ n, x ∈ g n (s n)) → Tendsto s atTop (𝓝 x)

/-- A topological space `X` is a *`β`-space* (Hodel) if there is a `g`-function `g : ℕ → X → Set X`
of open neighborhoods such that `x ∈ g n (s n)` for all `n` implies `s` has a cluster point. -/
abbrev IsBetaSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ g : ℕ → X → Set X, (∀ n x, IsOpen (g n x) ∧ x ∈ g n x) ∧
    ∀ (x : X) (s : ℕ → X), (∀ n, x ∈ g n (s n)) → ∃ y : X, MapClusterPt y atTop s

/-- A topological space `X` is *monotonically semi-stratifiable* (Chaber–Wicke) if it has a base
`ℬ` and an operator `g` such that decreasing basic neighborhoods `B n` with
`x ∈ g n (s n) (B n)` and `B (n + 1) ⊆ g n (s n) (B n)` force `s n → x`. -/
abbrev IsMonotonicallySemiStratifiable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ℬ : Set (Set X)) (g : ℕ → X → Set X → Set X),
    IsTopologicalBasis ℬ ∧
    (∀ n x B, B ∈ ℬ → x ∈ B → IsOpen (g n x B) ∧ x ∈ g n x B ∧ g n x B ⊆ B) ∧
    ∀ (x : X) (s : ℕ → X) (B : ℕ → Set X),
      (∀ n, B n ∈ ℬ ∧ s n ∈ B n ∧ x ∈ g n (s n) (B n) ∧ B (n + 1) ⊆ g n (s n) (B n)) →
      Tendsto s atTop (𝓝 x)

/-- A topological space `X` is a *monotonic `β`-space* (Chaber–Wicke) if it has a base `ℬ` and an
operator `g` such that decreasing basic neighborhoods `B n` with `x ∈ g n (s n) (B n)` and
`B (n + 1) ⊆ g n (s n) (B n)` force `s` to have a cluster point. -/
abbrev IsMonotonicBetaSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ (ℬ : Set (Set X)) (g : ℕ → X → Set X → Set X),
    IsTopologicalBasis ℬ ∧
    (∀ n x B, B ∈ ℬ → x ∈ B → IsOpen (g n x B) ∧ x ∈ g n x B ∧ g n x B ⊆ B) ∧
    ∀ (x : X) (s : ℕ → X) (B : ℕ → Set X),
      (∀ n, B n ∈ ℬ ∧ s n ∈ B n ∧ x ∈ g n (s n) (B n) ∧ B (n + 1) ⊆ g n (s n) (B n)) →
      ∃ y : X, MapClusterPt y atTop s

/-- A space `X` has a *`σ`-locally countable base*. -/
abbrev HasSigmaLocallyCountableBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X),
    (∀ n, IsLocallyCountable (fun U : B n => U.val)) ∧ IsTopologicalBasis (⋃ n, B n)

/-- A space `X` has a *`σ`-point-finite base*. -/
abbrev HasSigmaPointFiniteBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : ℕ → Set (Set X),
    (∀ n x, {U ∈ B n | x ∈ U}.Finite) ∧ IsTopologicalBasis (⋃ n, B n)

/-- A space `X` has a *weak uniform base* (WUB): a base `B` such that every infinite subfamily
of `B` containing `x` has intersection `{x}`. -/
abbrev HasWeakUniformBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ (x : X) (H : Set (Set X)), H ⊆ B → H.Infinite → (∀ U ∈ H, x ∈ U) → ⋂₀ H = {x}

/-- A space `X` has a *uniform base* (Alexandroff): a base `B` such that every infinite
subfamily of `B` containing `x` is a local base at `x`. -/
abbrev HasUniformBase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ (x : X) (H : Set (Set X)), H ⊆ B → H.Infinite → (∀ U ∈ H, x ∈ U) →
      ∀ U : Set X, IsOpen U → x ∈ U → ∃ V ∈ H, V ⊆ U

/-- A space `X` has a *base of countable order* (Arhangel'skii): a base `B` in which every
strictly decreasing sequence containing `x` forms a local base at `x`. -/
abbrev HasBaseOfCountableOrder (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ (x : X) (b : ℕ → Set X), (∀ n, b n ∈ B ∧ x ∈ b n) →
      (∀ n, b (n + 1) ⊂ b n) → ∀ U : Set X, IsOpen U → x ∈ U → ∃ n, b n ⊆ U

/-- A space `X` has an *orthobase* (Nyikos): a base `B` such that for every `H ⊆ B`, either
`⋂₀ H` is open or `⋂₀ H = {x}` and `H` is a local base at `x`. -/
abbrev HasOrthobase (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧
    ∀ H ⊆ B, IsOpen (⋂₀ H) ∨
      ∃ x : X, ⋂₀ H = {x} ∧ ∀ U : Set X, IsOpen U → x ∈ U → ∃ V ∈ H, V ⊆ U

/-- A topological space `X` is *symmetrizable* if its topology is determined by a symmetric
distance function `d : X → X → ℝ`. -/
abbrev IsSymmetrizable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ d : X → X → ℝ, (∀ x y, 0 ≤ d x y) ∧ (∀ x y, d x y = 0 ↔ x = y) ∧
    (∀ x y, d x y = d y x) ∧
    ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ ε : ℝ, 0 < ε ∧ {y : X | d x y < ε} ⊆ U

/-- A topological space `X` is *feebly compact* if every locally finite family of nonempty open
subsets is finite. -/
abbrev IsFeeblyCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) → ¬ LocallyFinite U

/-- A space `X` is a *Lašnev space* if it is `T₁` and is a closed continuous image of a
metrizable space. -/
abbrev IsLasnevSpace (X : Type) [TopologicalSpace X] : Prop :=
  T1Space X ∧ ∃ (M : Type) (_ : TopologicalSpace M) (f : M → X),
    MetrizableSpace M ∧ Continuous f ∧ IsClosedMap f ∧ Surjective f

/-- A space `X` is *rim-compact* if every point has a local open base of sets with compact
boundary. -/
abbrev IsRimCompact (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)

/-- A space `X` is *initially `κ`-compact* if every open cover of cardinality at most `κ` has a
finite subcover. -/
abbrev IsInitiallyKappaCompact (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ → #𝒰 ≤ κ →
    ∃ F : Finset (Set X), (∀ U ∈ F, U ∈ 𝒰) ∧ (⋃ U ∈ F, U) = univ

/-- A space `X` is *pseudo-`(α, β)`-compact* (Comfort) if for every `α`-indexed family of
nonempty open sets there is a point every neighborhood of which meets at least `β` members. -/
abbrev IsPseudoAlphaBetaCompact (X : Type u) [TopologicalSpace X]
    (α β : Cardinal.{u}) : Prop :=
  ∀ (ι : Type u) (U : ι → Set X), #ι = α → (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
    ∃ x : X, ∀ W : Set X, IsOpen W → x ∈ W → β ≤ #{i : ι | (W ∩ U i).Nonempty}

/-- A space `X` is *weakly first countable* (Arhangel'skii) if each point has a decreasing
sequence of sets `B x n ∋ x` such that `U` is open iff every `x ∈ U` has `B x n ⊆ U`. -/
abbrev IsWeaklyFirstCountable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ B : X → ℕ → Set X,
    (∀ x n, x ∈ B x n ∧ B x (n + 1) ⊆ B x n) ∧
    ∀ U : Set X, IsOpen U ↔ ∀ x ∈ U, ∃ n, B x n ⊆ U

/-- A regular `T₁` space `X` is *`R`-closed* if it is closed in every regular `T₁` space into
which it embeds. -/
abbrev IsRClosedSpace (X : Type) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧
    ∀ (Y : Type) [TopologicalSpace Y] (e : X → Y),
      RegularSpace Y → T1Space Y → IsEmbedding e → IsClosed (range e)

/-- A regular `T₁` space `X` is *`RC`-regular* if it embeds into an `R`-closed space. -/
abbrev IsRcRegularSpace (X : Type) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y), IsRClosedSpace Y ∧ IsEmbedding e

/-- A topological space `X` is a *`q`-space* (Michael) if each point has a sequence of open
neighborhoods `N n` such that any sequence of distinct points `y n ∈ N n` has a cluster point. -/
abbrev IsQSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ N : ℕ → Set X, (∀ n, IsOpen (N n) ∧ x ∈ N n) ∧
    ∀ y : ℕ → X, (∀ n, y n ∈ N n) → Injective y → ∃ z : X, MapClusterPt z atTop y

/-- A Hausdorff space `X` is *preparacompact* (resp. *`ℵ`-preparacompact* when restricting to
uncountable index sets) in the sense of Briggs–Smith. -/
abbrev IsPreparacompact (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (ι : Type u) (H : ι → Set X),
      (∀ i, IsOpen (H i) ∧ ∃ U ∈ 𝒰, H i ⊆ U) ∧ (⋃ i, H i = univ) ∧
      ∀ (B : Set ι) (p q : B → X), B.Infinite →
        (∀ i : B, p i ∈ H i.val ∧ q i ∈ H i.val) → Injective p → Injective q →
        (∃ x : X, x ∈ closure (range p \ {x})) → ∃ y : X, y ∈ closure (range q \ {y})

/-- A Hausdorff space `X` is *`ℵ`-preparacompact* (Smith). -/
abbrev IsAlephPreparacompact (X : Type u) [TopologicalSpace X] : Prop :=
  T2Space X ∧ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ (ι : Type u) (H : ι → Set X),
      (∀ i, IsOpen (H i) ∧ ∃ U ∈ 𝒰, H i ⊆ U) ∧ (⋃ i, H i = univ) ∧
      ∀ (B : Set ι) (p q : B → X), ¬ B.Countable →
        (∀ i : B, p i ∈ H i.val ∧ q i ∈ H i.val) → Injective p → Injective q →
        (∃ x : X, x ∈ closure (range p \ {x})) → ∃ y : X, y ∈ closure (range q \ {y})

/-- A topological space `X` is *expandable* if every locally finite family of closed sets can be
expanded to a locally finite family of open sets. -/
abbrev IsExpandable (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type u) (F : ι → Set X), (∀ i, IsClosed (F i)) → LocallyFinite F →
    ∃ U : ι → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧ LocallyFinite U

/-- The box product topology on `∀ i, X i`. -/
abbrev boxTopology {ι : Type u} (X : ι → Type v) [∀ i, TopologicalSpace (X i)] :
    TopologicalSpace (∀ i, X i) :=
  generateFrom {S : Set (∀ i, X i) |
    ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ S = {f | ∀ i, f i ∈ U i}}

/-- A metric continuum `X` is *tree-like* if every finite open cover admits a finite open
refinement whose nerve is a finite tree. -/
abbrev IsTreeLikeContinuum (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧
    ∀ (k : ℕ) (W : Fin k → Set X), (∀ i, IsOpen (W i)) → (⋃ i, W i = univ) →
      ∃ (m : ℕ) (U : Fin m → Set X), 0 < m ∧
        (∀ j, IsOpen (U j) ∧ (U j).Nonempty ∧ ∃ i, U j ⊆ W i) ∧ (⋃ j, U j = univ) ∧
        (∀ a b c : Fin m, a ≠ b → b ≠ c → a ≠ c → U a ∩ U b ∩ U c = ∅) ∧
        (∀ a b : Fin m, ∃ (l : ℕ) (p : Fin (l + 1) → Fin m),
          p ⟨0, Nat.zero_lt_succ l⟩ = a ∧ p ⟨l, Nat.lt_succ_self l⟩ = b ∧
          ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) ∧
        {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard = m - 1

/-- A metric continuum `X` is a *solenoid* if it is homeomorphic to the inverse limit of circles
under covering maps `z ↦ z^(k n)` with `k n ≥ 2`. -/
abbrev IsSolenoid (X : Type) [TopologicalSpace X] : Prop :=
  ∃ k : ℕ → ℕ, (∀ n, 2 ≤ k n) ∧
    Nonempty (X ≃ₜ {s : ℕ → Circle // ∀ n, (s (n + 1)) ^ (k n) = s n})

/-- A continuous map `f : X → Y` is *universal* if for every continuous `g : X → Y` there is a
coincidence point `x` with `f x = g x`. -/
abbrev IsUniversalMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ ∀ g : X → Y, Continuous g → ∃ x : X, f x = g x

/-- A continuous surjection `f : X → Y` between continua is *semi-confluent* if for every
subcontinuum `Q ⊆ Y` and any two components `C₁, C₂` of `f⁻¹(Q)`, either `f(C₁) ⊆ f(C₂)` or
`f(C₂) ⊆ f(C₁)`. -/
abbrev IsSemiConfluentMap {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) : Prop :=
  Continuous f ∧ Surjective f ∧ ∀ Q : Set Y, IsCompact Q → IsConnected Q → Q.Nonempty →
    ∀ x₁ x₂ : ↥(f ⁻¹' Q),
      let C₁ := (Subtype.val : ↥(f ⁻¹' Q) → X) '' connectedComponent x₁
      let C₂ := (Subtype.val : ↥(f ⁻¹' Q) → X) '' connectedComponent x₂
      f '' C₁ ⊆ f '' C₂ ∨ f '' C₂ ⊆ f '' C₁

/-- A metric continuum `X` is *semi-Kelley* (Charatonik–Charatonik) if for every subcontinuum `K`
of `X`, any two maximal limit continua `M₁, M₂` in `K` are comparable under inclusion. -/
abbrev IsSemiKelleyContinuum (X : Type) [TopologicalSpace X] : Prop :=
  IsMetricContinuum X ∧
    ∀ K : SubcontinuumHyperspace X,
      let IsLimitIn (M : SubcontinuumHyperspace X) : Prop :=
        M.val.val ⊆ K.val.val ∧ ∃ s : ℕ → SubcontinuumHyperspace X, Tendsto s atTop (𝓝 M)
      let IsMaxLimit (M : SubcontinuumHyperspace X) : Prop :=
        IsLimitIn M ∧ ∃ s : ℕ → SubcontinuumHyperspace X, Tendsto s atTop (𝓝 M) ∧
          ∀ (s' : ℕ → SubcontinuumHyperspace X) (M' : SubcontinuumHyperspace X),
            (∀ n, (s n).val.val ⊆ (s' n).val.val) → Tendsto s' atTop (𝓝 M') →
            M'.val.val ⊆ K.val.val → M' = M
      ∀ M₁ M₂ : SubcontinuumHyperspace X, IsMaxLimit M₁ → IsMaxLimit M₂ →
        M₁.val.val ⊆ M₂.val.val ∨ M₂.val.val ⊆ M₁.val.val

/-- A topological space `X` is *2-homogeneous* if every ordered pair of distinct points can be
mapped to any other ordered pair of distinct points by an autohomeomorphism. -/
abbrev IsTwoHomogeneous (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ x₁ x₂ y₁ y₂ : X, x₁ ≠ x₂ → y₁ ≠ y₂ → ∃ h : X ≃ₜ X, h x₁ = y₁ ∧ h x₂ = y₂

/-- A topological space `X` is a *`γ`-space* (Hodel) if there is a `g`-function of open
neighborhoods such that `{g n x}` is a local base and for each `x, n` there is `m` with
`y ∈ g m x → g m y ⊆ g n x`. -/
abbrev IsGammaTopSpace (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ g : ℕ → X → Set X,
    (∀ n x, IsOpen (g n x) ∧ x ∈ g n x) ∧
    (∀ x U, IsOpen U → x ∈ U → ∃ n, g n x ⊆ U) ∧
    ∀ x n, ∃ m, ∀ y ∈ g m x, g m y ⊆ g n x

/-- A topological space `X` is *quasi-metrizable* if it admits a `γ`-space `g`-function with
uniform step `m = n + 1`. -/
abbrev IsQuasiMetrizable (X : Type u) [TopologicalSpace X] : Prop :=
  ∃ g : ℕ → X → Set X,
    (∀ n x, IsOpen (g n x) ∧ x ∈ g n x) ∧
    (∀ x U, IsOpen U → x ∈ U → ∃ n, g n x ⊆ U) ∧
    ∀ x n, ∀ y ∈ g (n + 1) x, g (n + 1) y ⊆ g n x

/-- Universal property of the free Markov topological group `G` on a Tychonoff space `X`. -/
abbrev IsFreeTopologicalGroupOn (X : Type) [TopologicalSpace X]
    (G : Type) [Group G] [TopologicalSpace G] (ι : X → G) : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧ IsEmbedding ι ∧
    ∀ (H : Type) [Group H] [TopologicalSpace H] (f : X → H),
      IsTopologicalGroup H → T2Space H → Continuous f →
      ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x

/-- Universal property of the free abelian Markov topological group `G` on a Tychonoff space
`X`. -/
abbrev IsFreeAbelianTopologicalGroupOn (X : Type) [TopologicalSpace X]
    (G : Type) [CommGroup G] [TopologicalSpace G] (ι : X → G) : Prop :=
  IsTopologicalGroup G ∧ T2Space G ∧ IsEmbedding ι ∧
    ∀ (H : Type) [CommGroup H] [TopologicalSpace H] (f : X → H),
      IsTopologicalGroup H → T2Space H → Continuous f →
      ∃! φ : G →* H, Continuous φ ∧ ∀ x : X, φ (ι x) = f x

/-- Universal property of an abstract free abelian group `G` on a generator type `I`. -/
abbrev IsFreeAbelianGroupOn (I : Type) (G : Type) [CommGroup G] (ι : I → G) : Prop :=
  ∀ (H : Type) [CommGroup H] (f : I → H), ∃! φ : G →* H, ∀ i : I, φ (ι i) = f i

/-- A space `X` is an *`M₀`-space* if it is regular `T₁` and admits a `σ`-closure-preserving
clopen basis. -/
abbrev IsM0Space (X : Type u) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧
    ∃ (ι : ℕ → Type u) (B : ∀ n, ι n → Set X),
      (∀ n, IsClosurePreserving (B n) ∧ ∀ i, IsClopen (B n i)) ∧
      IsTopologicalBasis (⋃ n, range (B n))

/-- A space `X` is a *`μ`-space* (Nagami) if it embeds into a countable product of paracompact
`F_σ`-metrizable spaces. -/
abbrev IsMuSpace (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : ℕ → Type) (_ : ∀ n, TopologicalSpace (Y n)) (e : X → ∀ n, Y n),
    IsEmbedding e ∧ ∀ n, ParacompactSpace (Y n) ∧ T2Space (Y n) ∧
      ∃ F : ℕ → Set (Y n), (∀ k, IsClosed (F k) ∧ MetrizableSpace (F k)) ∧ ⋃ k, F k = univ

/-- A space `X` is an *`EM₃`-space* (Oka) if it is a perfect continuous image of a stratifiable
space of covering dimension zero. -/
abbrev IsEm3Space (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → X),
    IsStratifiableSpace Y ∧ CoveringDimLe 0 Y ∧ IsPerfectMap f

/-- A regular `T₁` space `X` is *ACRIN* if every regular `T₁` continuous image of `X` is
normal. -/
abbrev IsAcrinSpace (X : Type) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧
    ∀ (Y : Type) [TopologicalSpace Y] (f : X → Y),
      RegularSpace Y → T1Space Y → Continuous f → Surjective f → NormalSpace Y

/-- Transfinite small inductive dimension `trind(X) ≤ α` for `α : Ordinal.{0}`, defined as the
least inductive relation on `Ordinal.{0} × Set X` closed under the Menger–Urysohn step. -/
abbrev TransfiniteSmallIndLe (α : Ordinal.{0}) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ P : Ordinal.{0} → Set X → Prop,
    (∀ (γ : Ordinal.{0}) (S : Set X),
      (∀ x ∈ S, ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
          ((S ∩ closure (S ∩ V)) \ V = ∅ ∨
            ∃ β : Ordinal.{0}, β < γ ∧ P β ((S ∩ closure (S ∩ V)) \ V))) →
      P γ S) →
    P α univ

/-- Borst's transfinite covering dimension `trdim(X) ≤ α` for `α : Ordinal.{0}`, defined via a
strictly decreasing ordinal rank on essential finite families of disjoint closed pairs. -/
abbrev TransfiniteCoveringDimLe (α : Ordinal.{0}) (X : Type) [TopologicalSpace X] : Prop :=
  let Pair := {p : Set X × Set X // IsClosed p.1 ∧ IsClosed p.2 ∧ Disjoint p.1 p.2}
  let IsEssential (σ : Set Pair) : Prop :=
    σ.Finite ∧ ¬ ∃ U V : Pair → Set X,
      (∀ p ∈ σ, IsOpen (U p) ∧ IsOpen (V p) ∧ Disjoint (U p) (V p) ∧
        p.val.1 ⊆ U p ∧ p.val.2 ⊆ V p) ∧
      (⋂ p ∈ σ, (U p ∪ V p)ᶜ) = ∅
  ∃ r : Set Pair → Ordinal.{0}, r ∅ ≤ α ∧
    ∀ (σ : Set Pair) (a : Pair), σ.Finite → a ∉ σ →
      IsEssential (insert a σ) → r (insert a σ) < r σ

/-- The `σ`-algebra of subsets of `X` generated by a family `𝒢 : Set (Set X)`. -/
abbrev SigmaAlgebraGeneratedBy {X : Type u} (𝒢 : Set (Set X)) : Set (Set X) :=
  {A : Set X | ∀ 𝒜 : Set (Set X), 𝒢 ⊆ 𝒜 → (∀ S ∈ 𝒜, Sᶜ ∈ 𝒜) →
    (∀ f : ℕ → Set X, (∀ n, f n ∈ 𝒜) → (⋃ n, f n) ∈ 𝒜) → A ∈ 𝒜}

/-- A space `X` is *`p`-compact* (Bernstein) for a free ultrafilter `p : Ultrafilter ℕ` if every
sequence `s : ℕ → X` has a `p`-limit. -/
abbrev IsPCompactSpace (p : Ultrafilter ℕ) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ s : ℕ → X, ∃ x : X, Tendsto s (p : Filter ℕ) (𝓝 x)

/-- Subuniform ultrafilter space `U_α(κ)` of ultrafilters on `κ` whose every member has size at
least `α`. -/
abbrev SubuniformUltrafilterSpace (κ : Type u) (α : Cardinal.{u}) : Type u :=
  {U : Ultrafilter κ // ∀ A ∈ U, α ≤ #A}

/-- Two regular `T₁` spaces are *coabsolute* if they share a common Iliadis absolute. -/
abbrev AreCoabsolute (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∃ (E : Type) (_ : TopologicalSpace E), IsAbsoluteOf E X ∧ IsAbsoluteOf E Y

/-- A *strong S-space* is a regular `T₁` non-Lindelöf space all of whose finite powers are
hereditarily separable. -/
abbrev IsStrongSSpace (X : Type) [TopologicalSpace X] : Prop :=
  RegularSpace X ∧ T1Space X ∧ ¬ LindelofSpace X ∧
    ∀ n : ℕ, HereditarilySeparableSpace (Fin n → X)

/-! ## Section 1: Cardinal Invariants (Contributed Problems A) -/

/-- Arhangel'skii's question on compact spaces with `c(X) = t(X) < d(X)`
[pearl-2003-topology-proceedings-problems, Contributed Problems A6, p. 8; Type A (ZFC)]. Does
there exist in ZFC a compact Hausdorff space `X` satisfying `c(X) = t(X) < d(X)`? -/
def PearlA06CompactCellularityTightnessLtDensityZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧
    topCellularity X = topTightness X ∧ topTightness X < topDensity X

/-- Przymusiński's question on isometrically universal metric spaces of arbitrary weight
[pearl-2003-topology-proceedings-problems, Contributed Problems A7, p. 8; Type A (ZFC)]. For
every infinite cardinal `κ`, does there exist an isometrically universal metric space of weight
at most `κ`? -/
def PearlA07IsometricallyUniversalMetricSpaceWeight : Prop :=
  ∀ κ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ κ →
    ∃ (U : Type) (_ : MetricSpace U), topWeight U ≤ κ ∧
      ∀ (X : Type) [MetricSpace X], topWeight X ≤ κ →
        ∃ f : X → U, Isometry f

/-- Saks's problem on covering `ℕ*` by cluster sets
[pearl-2003-topology-proceedings-problems, Contributed Problems A8, p. 8; Type A (ZFC)]. Is it
impossible in ZFC to cover `ℕ*` by fewer than `2^𝔠` cluster sets of sequences in `βℕ`? -/
def PearlA08BetaNatNotUnionFewerThanTwoPowCClusterSets : Prop :=
  let IsClusterSet (C : Set BetaNatRemainder) : Prop :=
    ∃ (x : BetaNatRemainder) (s : ℕ → Ultrafilter ℕ),
      C = {D : BetaNatRemainder |
        Tendsto s (D.val : Filter ℕ) (𝓝 x.val) ∧ {n : ℕ | s n ≠ x.val} ∈ D.val}
  ∀ 𝒞 : Set (Set BetaNatRemainder), (∀ C ∈ 𝒞, IsClusterSet C) →
    #𝒞 < (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) → ⋃₀ 𝒞 ≠ univ

/-- van Douwen's question on character versus weight for compact F-spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems A10, p. 8; Type A (ZFC)]. Does
every infinite compact Hausdorff F-space satisfy `χ(X) = w(X)`? -/
def PearlA10CompactFSpaceCharacterEqualsWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X → FSpace X →
    topCharacter X = topWeight X

/-- van Douwen's question on spread versus weight for compact F-spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems A10, p. 8; Type A (ZFC)]. Does
every infinite compact Hausdorff F-space satisfy `s(X) = w(X)`? -/
def PearlA10CompactFSpaceSpreadEqualsWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X → FSpace X →
    topSpread X = topWeight X

/-- van Douwen's question on character versus weight for compact basically disconnected spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems A10, p. 8; Type A (ZFC)]. Does
every infinite compact Hausdorff basically disconnected space satisfy `χ(X) = w(X)`? -/
def PearlA10CompactBasicallyDisconnectedCharEqWeight : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X → IsBasicallyDisconnected X →
    topCharacter X = topWeight X

/-- Grabner's question on character and tightness of `wrb` spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems A11, p. 8; Type A (ZFC)]. Does
every Hausdorff `wrb` space satisfy `χ(X) = t(X)`? -/
def PearlA11WrbSpaceCharacterEqualsTightness : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → IsWrbSpace X → topCharacter X = topTightness X

/-- Nyikos's question on arbitrarily large first-countable locally compact countably compact
spaces [pearl-2003-topology-proceedings-problems, Contributed Problems A12, p. 8;
Type C (Consistency)]. Does there exist for every cardinal `κ` a first-countable, locally
compact, countably compact Hausdorff space of cardinality at least `κ`? -/
def PearlA12FirstCountableLocallyCompactCCArbitrarilyLarge : Prop :=
  ∀ κ : Cardinal.{0}, ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧ FirstCountableTopology X ∧ LocallyCompactSpace X ∧
    CountablyCompactSpace X ∧ κ ≤ #X

/-- van Douwen's question comparing `ℕ`-compactness and realcompactness closed-embedding
exponents [pearl-2003-topology-proceedings-problems, Contributed Problems A13, p. 8;
Type A (ZFC)]. Does there exist an `ℕ`-compact Tychonoff space `X` whose least closed-embedding
power into `ℕ` strictly differs from its least closed-embedding power into `ℝ`? -/
def PearlA13NatCompactClosedEmbedExponentDiffersReal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ (∃ (ι : Type) (e : X → (ι → ℕ)), IsClosedEmbedding e) ∧
    sInf {κ : Cardinal.{0} | ∃ (ι : Type) (e : X → (ι → ℕ)), #ι = κ ∧ IsClosedEmbedding e} ≠
    sInf {κ : Cardinal.{0} | ∃ (ι : Type) (e : X → (ι → ℝ)), #ι = κ ∧ IsClosedEmbedding e}

/-- van Douwen's question on zero-dimensional compact preimages of the same cardinality
[pearl-2003-topology-proceedings-problems, Contributed Problems A14, p. 8; Type A (ZFC)]. Is
every nonempty compact Hausdorff space a continuous image of a zero-dimensional compact
Hausdorff space of the same cardinality? -/
def PearlA14CompactImageOfZeroDimSameCardinality : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → CompactSpace X → T2Space X →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (f : Z → X),
      CompactSpace Z ∧ T2Space Z ∧ ZeroDimensionalSpace Z ∧
      #Z = #X ∧ Continuous f ∧ Surjective f

/-- van Douwen's question on zero-dimensional compact preimages of the same character
[pearl-2003-topology-proceedings-problems, Contributed Problems A14, p. 8; Type A (ZFC)]. Is
every nonempty compact Hausdorff space a continuous image of a zero-dimensional compact
Hausdorff space of the same character? -/
def PearlA14CompactImageOfZeroDimSameCharacter : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → CompactSpace X → T2Space X →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (f : Z → X),
      CompactSpace Z ∧ T2Space Z ∧ ZeroDimensionalSpace Z ∧
      topCharacter Z = topCharacter X ∧ Continuous f ∧ Surjective f

/-- van Douwen's question on hereditarily paracompact spaces of weight `κ` and size `2^κ`
[pearl-2003-topology-proceedings-problems, Contributed Problems A15, p. 8; Type A (ZFC)]. Does
there exist for every infinite cardinal `κ` a hereditarily paracompact Hausdorff space of weight
`κ` and cardinality `2^κ`? -/
def PearlA15HereditarilyParacompactWeightKappaCardExp : Prop :=
  ∀ κ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ κ →
    ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧ HereditarilyParacompactSpace X ∧
      topWeight X = κ ∧ #X = (2 : Cardinal.{0}) ^ κ

/-- van Douwen's question on homogeneous compacta of character `κ` and weight `2^κ`
[pearl-2003-topology-proceedings-problems, Contributed Problems A16, p. 9; Type A (ZFC)]. Does
there exist for every infinite cardinal `κ` a homogeneous compact Hausdorff space of character
`κ` and weight `2^κ`? -/
def PearlA16HomogeneousCompactCharKappaWeightTwoPow : Prop :=
  ∀ κ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ κ →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ IsHomogeneousSpace X ∧
      topCharacter X = κ ∧ topWeight X = (2 : Cardinal.{0}) ^ κ

/-- van Douwen's question on regular spaces without a Noetherian base in ZFC
[pearl-2003-topology-proceedings-problems, Contributed Problems A17, p. 9; Type A (ZFC)]. Does
there exist in ZFC a regular `T₁` space admitting no Noetherian topological basis? -/
def PearlA17RegularSpaceWithoutNoetherianBaseZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ ¬ HasNoetherianBase X

/-- García-Máynez's question on pluming degree and compact neighborhood bases
[pearl-2003-topology-proceedings-problems, Contributed Problems A20, p. 9; Type A (ZFC)]. In a
regular `T₁` space of pluming degree at most `κ` (`κ ≥ ℵ₀`), does every compact subset lie in a
compact subset admitting a neighborhood base of cardinality at most `κ`? -/
def PearlA20PlumingDegreeCompactNeighborhoodBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (κ : Cardinal.{0}),
    RegularSpace X → T1Space X → (ℵ₀ : Cardinal.{0}) ≤ κ →
    (∃ (ι : Type) (𝒢 : ι → Set (Set X)), #ι ≤ κ ∧
      (∀ i, (∀ U ∈ 𝒢 i, IsOpen U) ∧ ⋃₀ 𝒢 i = univ) ∧
      ∀ (x : X) (G : ι → Set X), (∀ i, G i ∈ 𝒢 i ∧ x ∈ G i) →
        IsCompact (⋂ i, closure (G i)) ∧
        ∀ W : Set X, IsOpen W → (⋂ i, closure (G i)) ⊆ W →
          ∃ F : Finset ι, (⋂ i ∈ F, closure (G i)) ⊆ W) →
    ∀ K : Set X, IsCompact K →
      ∃ L : Set X, IsCompact L ∧ K ⊆ L ∧
        ∃ ℬ : Set (Set X), #ℬ ≤ κ ∧ (∀ U ∈ ℬ, IsOpen U ∧ L ⊆ U) ∧
          ∀ W : Set X, IsOpen W → L ⊆ W → ∃ U ∈ ℬ, U ⊆ W

/-- Shapirovskii's question on closed tightness versus tightness in compact Hausdorff spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems A21, p. 9; Type A (ZFC)]. Can a
compact Hausdorff space have a point `x` where `t_c(x, X) < t(x, X)`? -/
def PearlA21CompactClosedTightnessLtTightness : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
    CompactSpace X ∧ T2Space X ∧
    let acc (A : Set X) : Cardinal.{0} :=
      sInf {κ : Cardinal.{0} | ∃ B ⊆ A, x ∈ closure (B \ {x}) ∧ #B = κ}
    sSup {κ : Cardinal.{0} | ∃ F : Set X, IsClosed F ∧ x ∈ closure (F \ {x}) ∧ acc F = κ} <
    sSup {κ : Cardinal.{0} | ∃ A : Set X, x ∈ closure (A \ {x}) ∧ acc A = κ}

/-- Shakhmatov's question on coarser and finer homogeneous topologies bounded by netweight
[pearl-2003-topology-proceedings-problems, Contributed Problems A22, p. 9; Type A (ZFC)]. Given a
Tychonoff homogeneous topology `t` on `X`, do there exist coarser and finer Tychonoff
homogeneous topologies `tLo` (`t ≤ tLo`) and `tHi` (`tHi ≤ t`) of weight at most `nw(X, t)`? -/
def PearlA22HomogeneousCoarserFinerWeightLeNetweight : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], T35Space X → IsHomogeneousSpace X →
    ∃ tLo tHi : TopologicalSpace X,
      t ≤ tLo ∧ tHi ≤ t ∧
      @T35Space X tLo ∧ @IsHomogeneousSpace X tLo ∧ @topWeight X tLo ≤ @topNetWeight X t ∧
      @T35Space X tHi ∧ @IsHomogeneousSpace X tHi ∧ @topWeight X tHi ≤ @topNetWeight X t

/-! ## Section 2: Generalized Metric Spaces, Metrization & Metric Spaces (B & BB) -/

/-- Przymusiński's question on embedding normal Moore spaces into separable Moore spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems B1, p. 9; Type A (ZFC)]. Can
every normal Moore space of weight at most `𝔠` be embedded into a separable Moore space? -/
def PearlB01NormalMooreWeightLeCEmbedsSeparableMoore : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → NormalSpace X → topWeight X ≤ (𝔠 : Cardinal.{0}) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      IsMooreSpace Y ∧ SeparableSpace Y ∧ IsEmbedding e

/-- Wicke's question on monotonically semi-stratifiable hereditarily submetacompact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems B5, p. 10; Type A (ZFC)]. Is
every monotonically semi-stratifiable `T₁` space that is hereditarily submetacompact
semi-stratifiable? -/
def PearlB05MonotonicallySemiStratifiableSubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsMonotonicallySemiStratifiable X →
    (∀ S : Set X, IsSubmetacompact S) → IsSemiStratifiable X

/-- Wicke's question on monotonic `β`-spaces that are hereditarily submetacompact
[pearl-2003-topology-proceedings-problems, Contributed Problems B6, p. 10; Type A (ZFC)]. Is
every monotonic `β`-space (`T₁`) that is hereditarily submetacompact a `β`-space? -/
def PearlB06MonotonicBetaHereditarilySubmetacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsMonotonicBetaSpace X →
    (∀ S : Set X, IsSubmetacompact S) → IsBetaSpace X

/-- Aull's metrization question for collectionwise normal `β`-spaces with a point-countable base
[pearl-2003-topology-proceedings-problems, Contributed Problems B8, p. 10; Type A (ZFC)]. Is
every regular `T₁`, collectionwise normal `β`-space with a point-countable base metrizable? -/
def PearlB08RegularCwnBetaPointCountableBaseMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsCollectionwiseNormal X →
    IsBetaSpace X → HasPointCountableBase X → MetrizableSpace X

/-- Aull's metrization question for quasi-developable collectionwise normal `β`-spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems B8, p. 10; Type A (ZFC)]. Is
every regular `T₁`, collectionwise normal, quasi-developable `β`-space metrizable? -/
def PearlB08RegularCwnBetaQuasiDevelopableMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsCollectionwiseNormal X →
    IsBetaSpace X → IsQuasiDevelopable X → MetrizableSpace X

/-- Aull's question on quasi-developability of the class `MOBI`
[pearl-2003-topology-proceedings-problems, Contributed Problems B9, p. 10; Type A (ZFC)]. Is
every regular `T₁` space obtained from a metrizable space by a finite composition of open
compact continuous surjections quasi-developable? -/
def PearlB09MobiSpaceIsQuasiDevelopable : Prop :=
  ∀ (n : ℕ) (Y : Fin (n + 1) → Type) [∀ i, TopologicalSpace (Y i)]
    (f : ∀ i : Fin n, Y i.castSucc → Y i.succ),
    MetrizableSpace (Y ⟨0, Nat.zero_lt_succ n⟩) →
    (∀ i, RegularSpace (Y i) ∧ T1Space (Y i)) →
    (∀ i : Fin n, Continuous (f i) ∧ IsOpenMap (f i) ∧ Surjective (f i) ∧
      ∀ y : Y i.succ, IsCompact (f i ⁻¹' {y})) →
    IsQuasiDevelopable (Y ⟨n, Nat.lt_succ_self n⟩)

/-- Aull's question on `σ`-locally countable bases and quasi-developability
[pearl-2003-topology-proceedings-problems, Contributed Problems B10, p. 10; Type A (ZFC)]. Is
every regular `T₁` space with a `σ`-locally countable base quasi-developable? -/
def PearlB10SigmaLocallyCountableBaseQuasiDevelopable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → HasSigmaLocallyCountableBase X → IsQuasiDevelopable X

/-- Aull's question on collectionwise normal spaces with a `σ`-locally countable base
[pearl-2003-topology-proceedings-problems, Contributed Problems B11, p. 10; Type A (ZFC)]. Is
every collectionwise normal `T₁` space with a `σ`-locally countable base metrizable? -/
def PearlB11CwnSigmaLocallyCountableBaseMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsCollectionwiseNormal X → HasSigmaLocallyCountableBase X → MetrizableSpace X

/-- Aull's question on first-countable spaces with a weak uniform base
[pearl-2003-topology-proceedings-problems, Contributed Problems B12, p. 10; Type A (ZFC)]. Is
every first-countable `T₁` space with a weak uniform base quasi-developable? -/
def PearlB12FirstCountableWeakUniformBaseQuasiDev : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → FirstCountableTopology X → HasWeakUniformBase X → IsQuasiDevelopable X

/-- Aull's question on crowded developable spaces with a weak uniform base
[pearl-2003-topology-proceedings-problems, Contributed Problems B13, p. 10; Type A (ZFC)]. Does
every regular `T₁` developable space without isolated points and with a weak uniform base have
a uniform base? -/
def PearlB13DevelopableWubCrowdedHasUniformBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMooreSpace X → (∀ x : X, ¬ IsOpen ({x} : Set X)) → HasWeakUniformBase X →
    HasUniformBase X

/-- Arhangel'skii's `G_δ`-diagonal problem for regular Lindelöf symmetrizable spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems B14, p. 11; Type A (ZFC)]. Does
every regular `T₁` Lindelöf symmetrizable space have a `G_δ`-diagonal? -/
def PearlB14RegularLindelofSymmetrizableGDeltaDiag : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → LindelofSpace X → IsSymmetrizable X →
    HasGDeltaDiagonal X

/-- Junnila's question on `F_σ`-finer metrizable topologies and `σ`-spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems B16, p. 11; Type A (ZFC)]. Does
there exist in ZFC a set `X` with topologies `t₁ ≤ t₀` (`t₁` finer than `t₀`) such that every
`t₁`-open set is `F_σ` in `t₀`, `(X, t₁)` is metrizable, and `(X, t₀)` is not a `σ`-space? -/
def PearlB16FinerMetrizableFsigmaNotSigmaSpaceZfc : Prop :=
  ∃ (X : Type) (t₀ t₁ : TopologicalSpace X),
    t₁ ≤ t₀ ∧ @RegularSpace X t₀ ∧ @T1Space X t₀ ∧ @MetrizableSpace X t₁ ∧
    (∀ U : Set X, @IsOpen X t₁ U →
      ∃ F : ℕ → Set X, (∀ n, @IsClosed X t₀ (F n)) ∧ ⋃ n, F n = U) ∧
    ¬ @IsSigmaSpace X t₀

/-- Burke's question on `σ`-locally countable versus `σ`-disjoint bases
[pearl-2003-topology-proceedings-problems, Contributed Problems B18, p. 11;
Type C (Consistency)]. Is it consistent with ZFC that every regular `T₁` space with a
`σ`-locally countable base has a `σ`-disjoint base? -/
def PearlB18RegularSigmaLocCountableBaseSigmaDisjoint : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → HasSigmaLocallyCountableBase X → HasSigmaDisjointBase X

/-- Stephenson's question on regular feebly compact symmetrizable spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems B21, p. 11; Type A (ZFC)]. Is
every regular `T₁`, feebly compact, symmetrizable space first-countable? -/
def PearlB21RegularFeeblyCompactSymmetrizableC1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsFeeblyCompact X → IsSymmetrizable X →
    FirstCountableTopology X

/-- Nyikos's question on weakly submetacompact spaces with a base of countable order
[pearl-2003-topology-proceedings-problems, Contributed Problems B22, p. 11; Type A (ZFC)]. Is
every weakly submetacompact `T₁` space with a base of countable order quasi-developable? -/
def PearlB22WeaklySubmetacompactBcoQuasiDevelopable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsWeaklySubmetacompact X → HasBaseOfCountableOrder X → IsQuasiDevelopable X

/-- Nyikos's question on countably paracompact collectionwise normal spaces with a `σ`-locally
countable base [pearl-2003-topology-proceedings-problems, Contributed Problems B23, p. 11;
Type A (ZFC)]. Is every collectionwise normal, countably paracompact `T₁` space with a
`σ`-locally countable base metrizable? -/
def PearlB23CwnCountablyParacompactSigmaLocCountable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsCollectionwiseNormal X → CountablyParacompactSpace X →
    HasSigmaLocallyCountableBase X → MetrizableSpace X

/-- Nyikos's question on nonmetrizable paranormal Moore spaces in ZFC
[pearl-2003-topology-proceedings-problems, Contributed Problems B25, p. 12; Type A (ZFC)]. Does
there exist in ZFC a nonmetrizable paranormal Moore space? -/
def PearlB25NonmetrizableParanormalMooreSpaceZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMooreSpace X ∧ ¬ MetrizableSpace X ∧
    ∀ F : ℕ → Set X, (∀ n, IsClosed (F n)) → IsDiscreteFamily F →
      ∃ G : ℕ → Set X, (∀ n, IsOpen (G n) ∧ F n ⊆ G n) ∧ LocallyFinite G ∧
        ∀ n m, (G n ∩ F m).Nonempty → m = n

/-- Porter–Woods question on nonseparable feebly compact RC-perfect spaces in ZFC
[pearl-2003-topology-proceedings-problems, Contributed Problems B26, p. 12; Type A (ZFC)]. Does
there exist in ZFC a regular `T₁`, feebly compact, RC-perfect space that is not separable? -/
def PearlB26FeeblyCompactRcPerfectNonseparableZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ IsFeeblyCompact X ∧ ¬ SeparableSpace X ∧
    ∀ U : Set X, IsOpen U →
      ∃ F : ℕ → Set X, (∀ n, F n = closure (interior (F n))) ∧ ⋃ n, F n = U

/-- Porter–Woods question on nonnormal feebly compact RC-perfect spaces in ZFC
[pearl-2003-topology-proceedings-problems, Contributed Problems B26, p. 12; Type A (ZFC)]. Does
there exist in ZFC a regular `T₁`, feebly compact, RC-perfect space that is not normal? -/
def PearlB26FeeblyCompactRcPerfectNonnormalZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ IsFeeblyCompact X ∧ ¬ NormalSpace X ∧
    ∀ U : Set X, IsOpen U →
      ∃ F : ℕ → Set X, (∀ n, F n = closure (interior (F n))) ∧ ⋃ n, F n = U

/-- Borges's question on complete metric condensations of topologically complete submetrizable
spaces [pearl-2003-topology-proceedings-problems, Contributed Problems B31, p. 12;
Type A (ZFC)]. If `(X, t)` is Dieudonné-complete and submetrizable, does `X` admit a coarser
completely metrizable topology? -/
def PearlB31DieudonneCompleteSubmetrizableCompleteMetric : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X],
    (∃ u : UniformSpace X, u.toTopologicalSpace = t ∧ @CompleteSpace X u) →
    SubmetrizableSpace X →
    ∃ t' : TopologicalSpace X, t ≤ t' ∧ @IsCompletelyMetrizableSpace X t'

/-- Nyikos's consistency question on compacta with hereditarily collectionwise Hausdorff squares
[pearl-2003-topology-proceedings-problems, Contributed Problems B32, p. 12;
Type C (Consistency)]. Is it consistent with ZFC that every compact Hausdorff space whose square
is hereditarily collectionwise Hausdorff is metrizable? -/
def PearlB32CompactHereditarilyCwhSquareMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X →
    (∀ S : Set (X × X), IsCollectionwiseHausdorff S) → MetrizableSpace X

/-- Hoshina's question on embedding Lašnev spaces into closed images of complete metric spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems B34, p. 12; Type A (ZFC)]. Can
every Lašnev space be embedded into a closed continuous image of a completely metrizable
space? -/
def PearlB34LasnevEmbedsInCompleteMetricClosedImage : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsLasnevSpace X →
    ∃ (M Y : Type) (_ : TopologicalSpace M) (_ : TopologicalSpace Y) (f : M → Y) (e : X → Y),
      IsCompletelyMetrizableSpace M ∧ T1Space Y ∧
      Continuous f ∧ IsClosedMap f ∧ Surjective f ∧ IsEmbedding e

/-- Just–Wicke question on bisequential images of metrizable spaces with complete fibers
[pearl-2003-topology-proceedings-problems, Contributed Problems B36, p. 13; Type A (ZFC)]. Is
every bisequential Hausdorff space a continuous image of a metrizable space under a map with
completely metrizable fibers? -/
def PearlB36BisequentialImageMetrizableCompleteFibers : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], T2Space Y → IsBisequentialSpace Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      MetrizableSpace X ∧ Continuous f ∧ Surjective f ∧
      ∀ y : Y, IsCompletelyMetrizableSpace ↥(f ⁻¹' {y})

/-- Lin's question on `k_R`-spaces with a `σ`-closure-preserving compact `k`-network
[pearl-2003-topology-proceedings-problems, Contributed Problems B39, p. 13; Type A (ZFC)]. Must
every Tychonoff `k_R`-space with a `σ`-closure-preserving compact `k`-network be a `k`-space? -/
def PearlB39SigmaCpCompactKNetworkKRSpaceIsKSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∀ f : X → ℝ, (∀ K : Set X, IsCompact K → Continuous (fun x : K => f x.val)) →
      Continuous f) →
    (∃ (ι : ℕ → Type) (P : ∀ n, ι n → Set X),
      (∀ n, IsClosurePreserving (P n) ∧ ∀ i, IsCompact (P n i)) ∧
      IsKNetworkFamily (⋃ n, range (P n))) →
    IsKSpace X

/-- Bennett–Lutzer consistency question on Lindelöf LOTS paracompact off the diagonal
[pearl-2003-topology-proceedings-problems, Contributed Problems B41, p. 13;
Type C (Consistency)]. Is it consistent with ZFC that every Lindelöf LOTS whose punctured square
`X² \ Δ` is paracompact has a `σ`-point-finite base? -/
def PearlB41LindelofLotsParacompactOffDiagSigmaPfBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsLots X → LindelofSpace X → ParacompactSpace {p : X × X // p.1 ≠ p.2} →
    HasSigmaPointFiniteBase X

/-- Bennett–Lutzer question on first-countable LOTS hereditarily paracompact off the diagonal
[pearl-2003-topology-proceedings-problems, Contributed Problems B43, p. 13; Type A (ZFC)]. Must
every first-countable LOTS whose punctured square `X² \ Δ` is hereditarily paracompact have a
point-countable base? -/
def PearlB43FirstCountableLotsHParacompactOffDiagPcb : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsLots X → FirstCountableTopology X →
    HereditarilyParacompactSpace {p : X × X // p.1 ≠ p.2} →
    HasPointCountableBase X

/-- Hattori–Ohta problem on separable metric spaces with the unique midpoint property (UMP)
[pearl-2003-topology-proceedings-problems, Contributed Problems BB1, p. 13; Type A (ZFC)]. Is
every separable metric space in which every pair of distinct points has a unique equidistant
point homeomorphic to a subspace of `ℝ`? -/
def PearlBB01SeparableMetricUmpEmbedsRealLine : Prop :=
  ∀ (X : Type) [MetricSpace X], SeparableSpace X →
    (∀ x y : X, x ≠ y → ∃! p : X, dist x p = dist y p) →
    ∃ e : X → ℝ, IsEmbedding e

/-- Hattori–Ohta problem on rim-compact separable metric spaces with WUMP
[pearl-2003-topology-proceedings-problems, Contributed Problems BB2, p. 14; Type A (ZFC)]. Is
every rim-compact separable metric space in which every pair of distinct points has at most one
equidistant point homeomorphic to a subspace of `ℝ`? -/
def PearlBB02RimCompactSeparableMetricWumpEmbedsReal : Prop :=
  ∀ (X : Type) [MetricSpace X], SeparableSpace X → IsRimCompact X →
    (∀ x y p q : X, x ≠ y → dist x p = dist y p → dist x q = dist y q → p = q) →
    ∃ e : X → ℝ, IsEmbedding e

/-! ## Section 3: Compactness and Generalizations (Contributed Problems C) -/

/-- Przymusiński's question on embedding first-countable compacta into separable first-countable
spaces [pearl-2003-topology-proceedings-problems, Contributed Problems C1, p. 14; Type A (ZFC)].
Can every first-countable compact Hausdorff space be embedded into a separable first-countable
Hausdorff space? -/
def PearlC01FirstCountableCompactEmbedsSepFirstCount : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → FirstCountableTopology X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      T2Space Y ∧ SeparableSpace Y ∧ FirstCountableTopology Y ∧ IsEmbedding e

/-- Przymusiński's question on embedding first-countable compacta into separable first-countable
compacta [pearl-2003-topology-proceedings-problems, Contributed Problems C1, p. 14;
Type A (ZFC)]. Can every first-countable compact Hausdorff space be embedded into a separable
first-countable compact Hausdorff space? -/
def PearlC01FirstCountableCompactEmbedsSepFcCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → FirstCountableTopology X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      CompactSpace Y ∧ T2Space Y ∧ SeparableSpace Y ∧ FirstCountableTopology Y ∧ IsEmbedding e

/-- van Douwen's problem on nonhomogeneity of compacta mapping onto `βℕ`
[pearl-2003-topology-proceedings-problems, Contributed Problems C3, p. 14; Type A (ZFC)]. Must
every compact Hausdorff space that maps continuously onto `βℕ` be nonhomogeneous? -/
def PearlC03CompactMappingOntoBetaNatNonHomogeneous : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (∃ f : X → Ultrafilter ℕ, Continuous f ∧ Surjective f) → ¬ IsHomogeneousSpace X

/-- Comfort's generalized Katowice problem for subuniform ultrafilter spaces `U_α(κ)`
[pearl-2003-topology-proceedings-problems, Contributed Problems C6, p. 14; Type A (ZFC)]. If
`κ > α ≥ ℵ₀`, `μ > β ≥ ℵ₀`, and `U_α(κ)` is homeomorphic to `U_β(μ)`, must `#κ = #μ` and
`α = β`? -/
def PearlC06SubuniformUltrafilterSpacesHomeoEqualCard : Prop :=
  ∀ (κ μ : Type) (α β : Cardinal.{0}),
    (ℵ₀ : Cardinal.{0}) ≤ α → α < #κ → (ℵ₀ : Cardinal.{0}) ≤ β → β < #μ →
    Nonempty (SubuniformUltrafilterSpace κ α ≃ₜ SubuniformUltrafilterSpace μ β) →
    #κ = #μ ∧ α = β

/-- Comfort's optimal test cardinal `2^𝔠` for products of countably compact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C7, p. 14; Type A (ZFC)]. Does
there exist a family `{X_i : i ∈ I}` of Tychonoff spaces with `#I = 2^𝔠` whose every proper
subproduct is countably compact while the full product is not? -/
def PearlC07CountablyCompactProductOptimalTestCard : Prop :=
  ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)),
    #I = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ∧ (∀ i, T35Space (X i)) ∧
    (∀ J : Set I, J ≠ univ → CountablyCompactSpace (∀ i : J, X i.val)) ∧
    ¬ CountablyCompactSpace (∀ i : I, X i)

/-- Comfort's single-space version of the `2^𝔠` test cardinal for countable compactness
[pearl-2003-topology-proceedings-problems, Contributed Problems C7, p. 14; Type A (ZFC)]. Does
there exist a Tychonoff space `X` such that `X^I` is countably compact if and only if
`#I < 2^𝔠`? -/
def PearlC07SingleSpaceCountablyCompactIffLtTwoPowC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), T35Space X ∧
    ∀ I : Type, CountablyCompactSpace (I → X) ↔ #I < (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})

/-- Cameron's question on whether all compact spaces are strongly compact
[pearl-2003-topology-proceedings-problems, Contributed Problems C10, p. 15; Type A (ZFC)]. Does
every compact `T₁` space admit a finer maximal compact topology? -/
def PearlC10EveryCompactHasFinerMaximalCompact : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], CompactSpace X → T1Space X →
    ∃ t' : TopologicalSpace X, t' ≤ t ∧ @CompactSpace X t' ∧
      ∀ t'' : TopologicalSpace X, t'' ≤ t' → @CompactSpace X t'' → t'' = t'

/-- Cameron's question on maximal countably compact non-sequentially-compact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C13, p. 15; Type A (ZFC)]. Does
there exist a maximal countably compact `T₁` space that is not sequentially compact? -/
def PearlC13MaximalCountablyCompactNonSeqCompact : Prop :=
  ∃ (X : Type) (t : TopologicalSpace X),
    @T1Space X t ∧ @CountablyCompactSpace X t ∧ ¬ @SeqCompactSpace X t ∧
    ∀ t' : TopologicalSpace X, t' ≤ t → @CountablyCompactSpace X t' → t' = t

/-- Nyikos's question on compacta whose countably compact subsets are all compact
[pearl-2003-topology-proceedings-problems, Contributed Problems C17, p. 15; Type A (ZFC)]. If
every countably compact subspace of a compact Hausdorff space `X` is compact, must `X` be
sequentially compact? -/
def PearlC17CompactCountablyCompactSubsetsIsSeqCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (∀ S : Set X, CountablyCompactSpace S → IsCompact S) → SeqCompactSpace X

/-- van Douwen's question on compacta with hereditarily collectionwise normal squares
[pearl-2003-topology-proceedings-problems, Contributed Problems C19(1), p. 15; Type A (ZFC)]. Is
every compact Hausdorff space whose square is hereditarily collectionwise normal metrizable? -/
def PearlC19CompactHereditarilyCwnSquareMetrizable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
    (∀ S : Set (X × X), IsCollectionwiseNormal S) → MetrizableSpace X

/-- van Douwen's question on subspaces of infinite compacta with a point of character `≤ ℵ₁`
[pearl-2003-topology-proceedings-problems, Contributed Problems C20(1), p. 15; Type A (ZFC)].
Does every infinite compact Hausdorff space contain a subspace `Y` and point `y ∈ Y` with
`χ(y, Y) ≤ ℵ₁`? -/
def PearlC20InfiniteCompactHasSubspacePointCharLeW1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    ∃ (Y : Set X) (y : Y),
      topCharacterAt Y y ≤ (Cardinal.aleph 1 : Cardinal.{0}) ∧ ¬ IsOpen ({y} : Set Y)

/-- van Douwen's question on singleton intersections of `≤ ℵ₁` decreasing closed sets in compacta
[pearl-2003-topology-proceedings-problems, Contributed Problems C20(2), p. 15; Type A (ZFC)].
Does every infinite compact Hausdorff space admit a decreasing family of at most `ℵ₁` closed
sets with singleton intersection? -/
def PearlC20InfiniteCompactSingletonChainClosedLeW1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    ∃ (ι : Type) (_ : LinearOrder ι) (F : ι → Set X),
      Nonempty ι ∧ #ι ≤ (Cardinal.aleph 1 : Cardinal.{0}) ∧
      (∀ i, IsClosed (F i) ∧ ¬ (F i).Subsingleton) ∧ Antitone F ∧
      ∃! x : X, x ∈ ⋂ i, F i

/-- van Douwen's question on dense initially `κ`-compact subspaces of normal spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C23, p. 16; Type A (ZFC)]. Does
there exist an uncountable cardinal `κ` and a normal `T₁` space that is not initially
`κ`-compact yet has a dense initially `κ`-compact subspace? -/
def PearlC23NormalNotInitiallyKappaCompactDenseSub : Prop :=
  ∃ (κ : Cardinal.{0}) (X : Type) (_ : TopologicalSpace X) (D : Set X),
    (ℵ₀ : Cardinal.{0}) < κ ∧ NormalSpace X ∧ T1Space X ∧ Dense D ∧
    IsInitiallyKappaCompact D κ ∧ ¬ IsInitiallyKappaCompact X κ

/-- Pouzet's problem on infinite compact impartible spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C24 (Pouzet), p. 16;
Type C (Consistency)]. Does there exist an infinite compact Hausdorff space `X` such that for
every partition of `X` into two pieces `A` and `Aᶜ`, `X` embeds into `A` or into `Aᶜ`? -/
def PearlC24InfiniteCompactImpartibleSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ CompactSpace X ∧ T2Space X ∧
    ∀ A : Set X, (∃ e : X → ↥A, IsEmbedding e) ∨ (∃ e : X → ↥(Aᶜ), IsEmbedding e)

/-- Saks's question on spaces whose all powers are countably compact yet whose product is not
[pearl-2003-topology-proceedings-problems, Contributed Problems C25, p. 16; Type A (ZFC)]. Do
there exist Tychonoff spaces `X` and `Y` such that every power `X^I` and `Y^I` is countably
compact, yet `X × Y` is not countably compact? -/
def PearlC25AllPowersCountablyCompactBadProduct : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    T35Space X ∧ T35Space Y ∧
    (∀ I : Type, CountablyCompactSpace (I → X)) ∧
    (∀ I : Type, CountablyCompactSpace (I → Y)) ∧
    ¬ CountablyCompactSpace (X × Y)

/-- Comfort's finite-power drop question for pseudo-`(α, β)`-compactness at singular `β`
[pearl-2003-topology-proceedings-problems, Contributed Problems C26, p. 16; Type A (ZFC)]. For
singular `β ≥ ℵ₀`, `α ≥ β`, and `m ≥ 2`, does there exist an infinite Tychonoff space `X` such
that `X^(m - 1)` is pseudo-`(β, β)`-compact and `X^m` is not pseudo-`(α, ℵ₀)`-compact? -/
def PearlC26PseudoAlphaBetaCompactFinitePowerDrop : Prop :=
  ∀ (α β : Cardinal.{0}) (m : ℕ),
    (ℵ₀ : Cardinal.{0}) ≤ β → β ≤ α → (Cardinal.ord β).cof < β → 2 ≤ m →
    ∃ (X : Type) (_ : TopologicalSpace X),
      Infinite X ∧ T35Space X ∧
      IsPseudoAlphaBetaCompact (Fin (m - 1) → X) β β ∧
      ¬ IsPseudoAlphaBetaCompact (Fin m → X) α (ℵ₀ : Cardinal.{0})

/-- Comfort's countable-power drop question for pseudo-`(α, β)`-compactness
[pearl-2003-topology-proceedings-problems, Contributed Problems C27, p. 17; Type A (ZFC)]. For
`α > β ≥ ℵ₀` with `cf(α) = ℵ₀`, does there exist an infinite Tychonoff space `X` whose finite
powers are pseudo-`(α, β)`-compact yet `X^ℕ` is not pseudo-`(α, α)`-compact? -/
def PearlC27PseudoAlphaBetaCompactOmegaPowerDrop : Prop :=
  ∀ α β : Cardinal.{0},
    (ℵ₀ : Cardinal.{0}) ≤ β → β < α → (Cardinal.ord α).cof = (ℵ₀ : Cardinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      Infinite X ∧ T35Space X ∧
      (∀ m : ℕ, IsPseudoAlphaBetaCompact (Fin m → X) α β) ∧
      ¬ IsPseudoAlphaBetaCompact (ℕ → X) α α

/-- Watson's question on pseudocompact meta-Lindelöf noncompact spaces in ZFC
[pearl-2003-topology-proceedings-problems, Contributed Problems C30, p. 17; Type A (ZFC)]. Does
there exist in ZFC a Tychonoff pseudocompact meta-Lindelöf space that is not compact? -/
def PearlC30PseudocompactMetaLindelofNoncompactZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ PseudocompactSpace X ∧ IsMetaLindelof X ∧ ¬ CompactSpace X

/-- Przymusiński's question on embedding first-countable compacta in sequentially separable
spaces [pearl-2003-topology-proceedings-problems, Contributed Problems C34, p. 17;
Type A (ZFC)]. Can every first-countable compact Hausdorff space be embedded in a Hausdorff
space with a countable subset whose sequential closure is the whole space? -/
def PearlC34FirstCountableCompactEmbedsSeqSeparable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → FirstCountableTopology X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y) (D : Set Y),
      T2Space Y ∧ IsEmbedding e ∧ D.Countable ∧ seqClosureStep D = univ

/-- Nyikos's CH question on locally compact countably compact hereditarily separable spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C35, p. 17;
Type B (Conditional)]. Does CH alone imply the existence of a locally compact, countably
compact, hereditarily separable, noncompact Hausdorff space? -/
def PearlC35ChImpliesLocallyCompactCcHsNoncompact : Prop :=
  (𝔠 : Cardinal.{0}) = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧ LocallyCompactSpace X ∧ CountablyCompactSpace X ∧
      HereditarilySeparableSpace X ∧ ¬ CompactSpace X

/-- Nyikos's characterization question for productivity of initial `κ`-compactness
[pearl-2003-topology-proceedings-problems, Contributed Problems C37, p. 18;
Type C (Consistency)]. Is initial `κ`-compactness productive for all families of spaces if and
only if `κ` is a singular strong limit cardinal? -/
def PearlC37InitialKappaCompactProductiveIffStrongLim : Prop :=
  ∀ κ : Cardinal.{0}, (ℵ₀ : Cardinal.{0}) ≤ κ →
    ((∀ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)),
        (∀ i, IsInitiallyKappaCompact (X i) κ) → IsInitiallyKappaCompact (∀ i, X i) κ) ↔
      ((Cardinal.ord κ).cof < κ ∧ ∀ μ : Cardinal.{0}, μ < κ → (2 : Cardinal.{0}) ^ μ < κ))

/-- van Douwen's question on first-countable pseudocompact `ℵ₁`-compact non-countably-compact
spaces [pearl-2003-topology-proceedings-problems, Contributed Problems C38, p. 18;
Type A (ZFC)]. Does there exist in ZFC a first-countable, pseudocompact, regular `T₁` space
with no uncountable closed discrete subset that is not countably compact? -/
def PearlC38FirstCountablePseudocompactW1CompactNonCc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧ PseudocompactSpace X ∧
    (∀ D : Set X, IsClosed D → IsDiscrete D → D.Countable) ∧ ¬ CountablyCompactSpace X

/-- van Douwen's question on non-orderable countably compact self-similar closed spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C41, p. 18; Type A (ZFC)]. Does
there exist a regular `T₁`, noncompact, countably compact space that is homeomorphic to each of
its closed noncompact subspaces and is not linearly orderable? -/
def PearlC41NonOrderableCcHomeoClosedNoncompactSubs : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ CountablyCompactSpace X ∧ ¬ CompactSpace X ∧ ¬ IsLots X ∧
    ∀ F : Set X, IsClosed F → ¬ IsCompact F → Nonempty (↥F ≃ₜ X)

/-- van Douwen's question on Baire condensations to smaller weight
[pearl-2003-topology-proceedings-problems, Contributed Problems C47, p. 19; Type A (ZFC)]. Does
there exist a regular `T₁` Baire space `X` admitting a continuous bijection onto a regular `T₁`
space of strictly smaller weight, yet no continuous bijection onto a regular `T₁` Baire space
of strictly smaller weight? -/
def PearlC47RegularBaireBijectionSmallerWeightNoBaire : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ BaireSpace X ∧
    (∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      RegularSpace Y ∧ T1Space Y ∧ Continuous f ∧ Bijective f ∧ topWeight Y < topWeight X) ∧
    ¬ ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      RegularSpace Y ∧ T1Space Y ∧ BaireSpace Y ∧ Continuous f ∧ Bijective f ∧
      topWeight Y < topWeight X

/-- Porter's question on embedding Hausdorff spaces into CFC spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C49, p. 19; Type A (ZFC)]. Can
every Hausdorff space be embedded into a compactly functionally compact (CFC) Hausdorff
space? -/
def PearlC49EveryHausdorffEmbedsInCfcSpace : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T2Space X →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (e : X → Z),
      T2Space Z ∧ IsEmbedding e ∧
      ∀ (Y : Type) [TopologicalSpace Y] (f : Z → Y),
        T2Space Y → Continuous f → (∀ y : Y, IsCompact (f ⁻¹' {y})) → IsClosedMap f

/-- Porter's product question for CFC spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C50, p. 19; Type A (ZFC)]. Is
the product of two compactly functionally compact (CFC) Hausdorff spaces necessarily CFC? -/
def PearlC50ProductOfCfcSpacesIsCfc : Prop :=
  let IsCfc (Z : Type) [TopologicalSpace Z] : Prop :=
    T2Space Z ∧ ∀ (Y : Type) [TopologicalSpace Y] (f : Z → Y),
      T2Space Y → Continuous f → (∀ y : Y, IsCompact (f ⁻¹' {y})) → IsClosedMap f
  ∀ (X₁ X₂ : Type) [TopologicalSpace X₁] [TopologicalSpace X₂],
    IsCfc X₁ → IsCfc X₂ → IsCfc (X₁ × X₂)

/-- Malykhin's question on weakly first-countable compacta in ZFC
[pearl-2003-topology-proceedings-problems, Contributed Problems C51, p. 19; Type A (ZFC)]. Does
there exist in ZFC a weakly first-countable compact Hausdorff space that is not first
countable? -/
def PearlC51WeaklyFirstCountableCompactNotC1Zfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ IsWeaklyFirstCountable X ∧ ¬ FirstCountableTopology X

/-- Malykhin's cardinality question for weakly first-countable compacta in ZFC
[pearl-2003-topology-proceedings-problems, Contributed Problems C51, p. 19; Type A (ZFC)]. Does
there exist in ZFC a weakly first-countable compact Hausdorff space of cardinality strictly
greater than `𝔠`? -/
def PearlC51WeaklyFirstCountableCompactCardGtCZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ IsWeaklyFirstCountable X ∧ (𝔠 : Cardinal.{0}) < #X

/-- Shapirovskii's trilemma for infinite compact Hausdorff spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C52, p. 19; Type A (ZFC)]. Does
every infinite compact Hausdorff space contain either an embedded copy of `βℕ`, a point of
countable `π`-character, or a nontrivial convergent sequence? -/
def PearlC52CompactContainsBetaNatOrPiCharOrConvSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    ContainsBetaNat X ∨ (∃ x : X, topPiCharacterAt X x ≤ (ℵ₀ : Cardinal.{0})) ∨
    HasNontrivialConvergentSequence X

/-- Nyikos's question on `2^𝔰` as the minimum size of compacta without convergent sequences
[pearl-2003-topology-proceedings-problems, Contributed Problems C55, p. 20; Type A (ZFC)]. Is
`2^𝔰` always the smallest cardinality of an infinite compact Hausdorff space with no nontrivial
convergent sequences? -/
def PearlC55SmallestCompactNoConvSeqEqTwoPowSplitting : Prop :=
  sInf {κ : Cardinal.{0} | ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ CompactSpace X ∧ T2Space X ∧ ¬ HasNontrivialConvergentSequence X ∧ #X = κ} =
  (2 : Cardinal.{0}) ^ splittingNumber

/-- Nyikos's consistency question on hereditarily normal countably compact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C59, p. 20;
Type C (Consistency)]. Is it consistent with ZFC that every hereditarily normal (`T₅`)
countably compact space is either compact or contains an embedded copy of `ω₁`? -/
def PearlC59T5CountablyCompactIsCompactOrOmegaOne : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T5Space X → CountablyCompactSpace X →
    CompactSpace X ∨ ∃ e : OmegaOne → X, IsEmbedding e

/-- Friedler–Girou–Pettey–Porter question on hereditarily `R`-closed spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C60, p. 20; Type A (ZFC)]. Must
a regular `T₁` space in which every closed subset is `R`-closed be compact? -/
def PearlC60EveryClosedSubsetRClosedImpliesCompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    (∀ F : Set X, IsClosed F → IsRClosedSpace ↥F) → CompactSpace X

/-- Friedler–Girou–Pettey–Porter question on products of `R`-closed spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems C62, p. 20; Type A (ZFC)]. Is the
product of two `R`-closed spaces necessarily `RC`-regular? -/
def PearlC62ProductOfRClosedSpacesIsRcRegular : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    IsRClosedSpace X → IsRClosedSpace Y → IsRcRegularSpace (X × Y)

/-- Friedler–Girou–Pettey–Porter question on unique coarser minimal regular topologies
[pearl-2003-topology-proceedings-problems, Contributed Problems C63, p. 20; Type A (ZFC)]. If an
`R`-closed topology `t` admits a strictly coarser regular `T₁` topology, is there a unique
minimal regular `T₁` topology coarser than `t`? -/
def PearlC63RClosedUniqueCoarserMinimalRegular : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], IsRClosedSpace X →
    (∃ t₀ : TopologicalSpace X, t < t₀ ∧ @RegularSpace X t₀ ∧ @T1Space X t₀) →
    ∃! m : TopologicalSpace X,
      t ≤ m ∧ @RegularSpace X m ∧ @T1Space X m ∧
      ∀ t' : TopologicalSpace X, m ≤ t' → @RegularSpace X t' → @T1Space X t' → t' = m

/-- Friedler–Girou–Pettey–Porter question on factors of `RC`-regular products
[pearl-2003-topology-proceedings-problems, Contributed Problems C64, p. 20; Type A (ZFC)]. If
the product `X × Y` of nonempty regular `T₁` spaces is `RC`-regular, must `X` and `Y` each be
`RC`-regular? -/
def PearlC64ProductRcRegularImpliesFactorsRcRegular : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    Nonempty X → Nonempty Y → RegularSpace X → T1Space X → RegularSpace Y → T1Space Y →
    IsRcRegularSpace (X × Y) → IsRcRegularSpace X ∧ IsRcRegularSpace Y

/-- Tzannes's question on regular countably compact spaces with only constant real functions
[pearl-2003-topology-proceedings-problems, Contributed Problems C65, p. 20; Type A (ZFC)]. Does
there exist a nondegenerate regular `T₁`, first-countable, separable, countably compact space
on which every continuous real-valued function is constant? -/
def PearlC65RegularCountablyCompactOnlyConstantReals : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧ RegularSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧
    SeparableSpace X ∧ CountablyCompactSpace X ∧
    ∀ f : X → ℝ, Continuous f → ∀ x y : X, f x = f y

/-- Tzannes's question on regular countably compact spaces with only constant maps into any `T₂`
space [pearl-2003-topology-proceedings-problems, Contributed Problems C66, p. 20; Type A (ZFC)].
Does there exist, for every Hausdorff space `R`, a nondegenerate regular `T₁` countably compact
space on which every continuous map into `R` is constant? -/
def PearlC66RegularCountablyCompactOnlyConstantAnyT2 : Prop :=
  ∀ (R : Type) [TopologicalSpace R], T2Space R →
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nontrivial X ∧ RegularSpace X ∧ T1Space X ∧ CountablyCompactSpace X ∧
      ∀ f : X → R, Continuous f → ∀ x y : X, f x = f y

/-! ## Section 4: Paracompactness, Separation & Disconnectedness (D & E) -/

/-- Smith's question on `ℵ`-preparacompact weakly submetacompact regular `q`-spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D2, p. 21; Type A (ZFC)]. Is
every regular `T₁`, `ℵ`-preparacompact, weakly submetacompact `q`-space paracompact? -/
def PearlD02RegularQSpaceAlephPreparacompactWeakSub : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsQSpace X →
    IsAlephPreparacompact X → IsWeaklySubmetacompact X → ParacompactSpace X

/-- Smith's question on countable paracompactness of preparacompact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D3, p. 21; Type A (ZFC)]. Is
every preparacompact Hausdorff space countably paracompact? -/
def PearlD03PreparacompactIsCountablyParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsPreparacompact X → CountablyParacompactSpace X

/-- Smith's question on expandability of preparacompact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D3, p. 21; Type A (ZFC)]. Is
every preparacompact Hausdorff space expandable? -/
def PearlD03PreparacompactIsExpandable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsPreparacompact X → IsExpandable X

/-- Bankston's question on normal nonparacompact ultrapowers of paracompact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D5, p. 21; Type A (ZFC)]. Can a
topological ultrapower of a paracompact Hausdorff space be normal without being paracompact? -/
def PearlD05UltrapowerParacompactNormalNonparacompact : Prop :=
  ∃ (X I Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y)
    (D : Ultrafilter I) (q : (I → X) → Y),
    ParacompactSpace X ∧ T2Space X ∧ Surjective q ∧
    (∀ f g : I → X, q f = q g ↔ {i : I | f i = g i} ∈ D) ∧
    (∀ U : Set Y, IsOpen U ↔ ∀ f : I → X, q f ∈ U →
      ∃ V : I → Set X, (∀ i, IsOpen (V i)) ∧ {i : I | f i ∈ V i} ∈ D ∧
        ∀ g : I → X, {i : I | g i ∈ V i} ∈ D → q g ∈ U) ∧
    NormalSpace Y ∧ ¬ ParacompactSpace Y

/-- Nyikos's question on finite products of metacompact `σ`-scattered spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D9, p. 22; Type A (ZFC)]. Is the
product of two regular `T₁` metacompact `σ`-scattered spaces necessarily metacompact? -/
def PearlD09ProductMetacompactSigmaScatteredIsMeta : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    RegularSpace X → T1Space X → MetacompactSpace X →
    (∃ A : ℕ → Set X, (∀ n, ScatteredSpace ↥(A n)) ∧ ⋃ n, A n = univ) →
    RegularSpace Y → T1Space Y → MetacompactSpace Y →
    (∃ B : ℕ → Set Y, (∀ n, ScatteredSpace ↥(B n)) ∧ ⋃ n, B n = univ) →
    MetacompactSpace (X × Y)

/-- Nyikos's question on finite products of hereditarily `δθ`-refinable `σ`-scattered spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D11, p. 22; Type A (ZFC)]. Is
the product of two regular `T₁` hereditarily `δθ`-refinable `σ`-scattered spaces necessarily
hereditarily `δθ`-refinable? -/
def PearlD11ProductHereditarilyDeltaThetaSigmaScatt : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    RegularSpace X → T1Space X → (∀ S : Set X, IsDeltaThetaRefinable ↥S) →
    (∃ A : ℕ → Set X, (∀ n, ScatteredSpace ↥(A n)) ∧ ⋃ n, A n = univ) →
    RegularSpace Y → T1Space Y → (∀ S : Set Y, IsDeltaThetaRefinable ↥S) →
    (∃ B : ℕ → Set Y, (∀ n, ScatteredSpace ↥(B n)) ∧ ⋃ n, B n = univ) →
    ∀ S : Set (X × Y), IsDeltaThetaRefinable ↥S

/-- Williams's question on normal nonparacompact box products of compact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D14, p. 22; Type A (ZFC)]. Can
there exist a family of compact Hausdorff spaces whose box product is normal yet not
paracompact? -/
def PearlD14NormalNonparacompactBoxProductCompact : Prop :=
  ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)),
    (∀ i, CompactSpace (X i) ∧ T2Space (X i)) ∧
    @NormalSpace (∀ i, X i) (boxTopology X) ∧
    ¬ @ParacompactSpace (∀ i, X i) (boxTopology X)

/-- Williams's question on countable box products of compact linearly ordered spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D15, p. 22; Type A (ZFC)]. Is
the box product of countably many compact LOTS always paracompact? -/
def PearlD15BoxProductCountableCompactLotsParacompact : Prop :=
  ∀ (X : ℕ → Type) (_ : ∀ n, TopologicalSpace (X n)),
    (∀ n, CompactSpace (X n) ∧ IsLots (X n)) →
    @ParacompactSpace (∀ n, X n) (boxTopology X)

/-- Williams's Tukey-order criterion for paracompactness of `□^ω(ω + 1)`
[pearl-2003-topology-proceedings-problems, Contributed Problems D16, p. 22; Type A (ZFC)]. Does
Tukey equivalence between `ℕ × ω₂` and `ℕ → ℕ` imply that the countable box product
`□^ω(ω + 1)` is paracompact? -/
def PearlD16TukeyEquivOmegaOmegaTwoImpliesBoxPara : Prop :=
  let D := ℕ × Set.Iio (Ordinal.omega 2 : Ordinal.{0})
  let E := ℕ → ℕ
  ((∃ T : D → E, ∀ S : Set D, (∃ a : D, ∀ x ∈ S, x ≤ a) → ∃ b : E, ∀ x ∈ S, T x ≤ b) ∧
   (∃ T : E → D, ∀ S : Set E, (∃ a : E, ∀ x ∈ S, x ≤ a) → ∃ b : D, ∀ x ∈ S, T x ≤ b)) →
    @ParacompactSpace (ℕ → OnePoint ℕ) (boxTopology (fun _ : ℕ => OnePoint ℕ))

/-- Aull's question on collectionwise normal spaces with an orthobase
[pearl-2003-topology-proceedings-problems, Contributed Problems D17, p. 22; Type A (ZFC)]. Is
every collectionwise normal `T₁` space with an orthobase paracompact? -/
def PearlD17CwnOrthobaseParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsCollectionwiseNormal X → HasOrthobase X → ParacompactSpace X

/-- Aull's consistency question on normal spaces with an orthobase
[pearl-2003-topology-proceedings-problems, Contributed Problems D17, p. 22;
Type C (Consistency)]. Is it consistent with ZFC that every normal `T₁` space with an orthobase
is paracompact? -/
def PearlD17NormalOrthobaseParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    NormalSpace X → T1Space X → HasOrthobase X → ParacompactSpace X

/-- Katuta–Junnila problem on directed open covers with `σ`-cushioned refinements
[pearl-2003-topology-proceedings-problems, Contributed Problems D18, p. 23; Type A (ZFC)]. Is a
regular `T₁` space submetacompact whenever every directed open cover admits a `σ`-cushioned
refinement? -/
def PearlD18DirectedOpenCoverSigmaCushionedSubmeta : Prop :=
  ∀ (X : Type) [TopologicalSpace X], RegularSpace X → T1Space X →
    (∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      (∀ U ∈ 𝒰, ∀ V ∈ 𝒰, ∃ W ∈ 𝒰, U ∪ V ⊆ W) →
      ∃ (ι : ℕ → Type) (A : ∀ n, ι n → Set X) (B : ∀ n, ι n → Set X),
        (∀ n i, A n i ⊆ B n i ∧ B n i ∈ 𝒰) ∧
        (∀ n (J : Set (ι n)), closure (⋃ i ∈ J, A n i) ⊆ ⋃ i ∈ J, B n i) ∧
        (⋃ n, ⋃ i, A n i) = univ) →
    IsSubmetacompact X

/-- Reed's `MA + ¬CH` question on perfectly normal locally compact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D20, p. 23;
Type B (Conditional)]. Does `MA + ¬CH` imply that every perfectly normal locally compact
Hausdorff space is subparacompact? -/
def PearlD20MaNotChPerfectlyNormalLocallyCompactSubp : Prop :=
  MartinsAxiom ∧ (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) →
    ∀ (X : Type) [TopologicalSpace X],
      T2Space X → LocallyCompactSpace X → PerfectlyNormalSpace X → IsSubparacompact X

/-- Reed's ZFC question on non-perfect normal spaces of cardinality `ℵ₁` with a point-countable
base [pearl-2003-topology-proceedings-problems, Contributed Problems D21, p. 23; Type A (ZFC)].
Does there exist in ZFC a normal `T₁` space of cardinality `ℵ₁` with a point-countable base
that is not perfect? -/
def PearlD21NormalSizeAlephOnePcbNonPerfectZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ #X = (Cardinal.aleph 1 : Cardinal.{0}) ∧
    HasPointCountableBase X ∧ ¬ IsPerfectTopSpace X

/-- Grabner's paracompactness question for regular `wrb` spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D29, p. 24; Type A (ZFC)]. Is
every regular `T₁` `wrb` space that is submetacompact and `ℵ`-preparacompact paracompact? -/
def PearlD29RegularWrbSubmetacompactAlephPrePara : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → IsWrbSpace X →
    IsSubmetacompact X → IsAlephPreparacompact X → ParacompactSpace X

/-- Nyikos's question on quasi-developable collectionwise normal countably paracompact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D32, p. 24; Type A (ZFC)]. Is
every quasi-developable, collectionwise normal, countably paracompact `T₁` space
paracompact? -/
def PearlD32QuasiDevelopableCwnCountablyParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsQuasiDevelopable X → IsCollectionwiseNormal X →
    CountablyParacompactSpace X → ParacompactSpace X

/-- Burke–Nyikos question on closed discrete sets being `G_δ` in normal first-countable spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems D36, p. 25; Type A (ZFC)]. In
every normal, first-countable `T₁` space, must every closed discrete subspace be a `G_δ`
set? -/
def PearlD36NormalFirstCountableClosedDiscreteGDelta : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    NormalSpace X → T1Space X → FirstCountableTopology X →
    ∀ D : Set X, IsClosed D → IsDiscrete D → IsGδ D

/-- Borges–Wehrly problem on the countable power of the Sorgenfrey line being a D-space
[pearl-2003-topology-proceedings-problems, Contributed Problems D40, p. 25; Type A (ZFC)]. Is
the countable product of Sorgenfrey lines a D-space? -/
def PearlD40CountableProductSorgenfreyLineIsDSpace : Prop :=
  IsDSpace (ℕ → SorgenfreyLine)

/-- Szeptycki's question on strong collectionwise Hausdorffness of countably paracompact
first-countable CWH spaces [pearl-2003-topology-proceedings-problems, Contributed Problems D43,
p. 25; Type A (ZFC)]. Is every regular `T₁`, first-countable, countably paracompact,
collectionwise Hausdorff space strongly collectionwise Hausdorff? -/
def PearlD43FirstCountableCpCwhIsStronglyCwh : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    RegularSpace X → T1Space X → FirstCountableTopology X →
    CountablyParacompactSpace X → IsCollectionwiseHausdorff X →
    ∀ D : Set X, IsClosed D → IsDiscrete D →
      ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧ IsDiscreteFamily U

/-- Yamazaki's product problem for collectionwise normality with a stratifiable factor
[pearl-2003-topology-proceedings-problems, Contributed Problems D44, p. 26; Type A (ZFC)]. If
`X` is collectionwise normal `T₁`, `Y` is stratifiable, and `X × Y` is normal and countably
paracompact, must `X × Y` be collectionwise normal? -/
def PearlD44CwnTimesStratifiableNormalCpIsCwn : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    T1Space X → IsCollectionwiseNormal X → IsStratifiableSpace Y →
    NormalSpace (X × Y) → CountablyParacompactSpace (X × Y) →
    IsCollectionwiseNormal (X × Y)

/-- Wage's question on extremally disconnected strong S-spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems E2, p. 26;
Type C (Consistency)]. Is it consistent with ZFC that there exists an extremally disconnected
strong S-space? -/
def PearlE02ExtremallyDisconnectedStrongSSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsStrongSSpace X ∧ ExtremallyDisconnected X

/-- Arhangel'skii's question on coarser strongly zero-dimensional topologies
[pearl-2003-topology-proceedings-problems, Contributed Problems E5, p. 26; Type A (ZFC)]. Does
every zero-dimensional `T₁` space admit a coarser strongly zero-dimensional Tychonoff
topology? -/
def PearlE05ZeroDimHasCoarserStronglyZeroDimTopology : Prop :=
  ∀ (X : Type) [t : TopologicalSpace X], ZeroDimensionalSpace X → T1Space X →
    ∃ t' : TopologicalSpace X, t ≤ t' ∧ @T35Space X t' ∧ @StronglyZeroDimensional X t'

/-- Przymusiński's question on strong zero-dimensionality of Pixley–Roy hyperspaces
[pearl-2003-topology-proceedings-problems, Contributed Problems E6, p. 26; Type A (ZFC)]. Is
the Pixley–Roy hyperspace `ℱ[X]` strongly zero-dimensional for every Tychonoff space `X`? -/
def PearlE06PixleyRoyHyperspaceStronglyZeroDim : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    let PR := {F : Finset X // F.Nonempty}
    let tPR : TopologicalSpace PR := generateFrom {S : Set PR |
      ∃ (F : Finset X) (U : Set X), F.Nonempty ∧ IsOpen U ∧ (F : Set X) ⊆ U ∧
        S = {G : PR | F ⊆ G.val ∧ (G.val : Set X) ⊆ U}}
    @StronglyZeroDimensional PR tPR

/-- Watson's ZFC question on perfectly normal collectionwise Hausdorff non-CWN spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems E9, p. 27; Type A (ZFC)]. Does
there exist in ZFC a perfectly normal `T₁`, collectionwise Hausdorff space that is not
collectionwise normal? -/
def PearlE09PerfectlyNormalCwhNonCwnZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    PerfectlyNormalSpace X ∧ T1Space X ∧ IsCollectionwiseHausdorff X ∧
    ¬ IsCollectionwiseNormal X

/-- Nadler / Hattori–Ohta problem on totally disconnected separable metric UMP spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems E12, p. 27; Type A (ZFC)]. Must
every totally disconnected separable metric space with the unique midpoint property (UMP) be
zero-dimensional? -/
def PearlE12TotallyDisconnectedSeparableMetricUmpZd : Prop :=
  ∀ (X : Type) [MetricSpace X], SeparableSpace X → TotallyDisconnectedSpace X →
    (∀ x y : X, x ≠ y → ∃! p : X, dist x p = dist y p) → ZeroDimensionalSpace X

/-! ## Section 5: Continua Theory and Continuum Mappings (Contributed Problems F & G) -/

/-- Gordh–Lum problem on monotone retracts onto irreducible versus arbitrary pointed subcontinua
[pearl-2003-topology-proceedings-problems, Contributed Problems F5, p. 28; Type A (ZFC)]. In a
metric continuum `M` with basepoint `p`, if every subcontinuum irreducible from `p` to some
other point is a monotone retract of `M`, must every subcontinuum containing `p` be a monotone
retract of `M`? -/
def PearlF05IrreducibleMonotoneRetractEquivPointed : Prop :=
  ∀ (M : Type) [TopologicalSpace M] (p : M), IsMetricContinuum M →
    (∀ (q : M) (K : Set M), IsCompact K → IsConnected K → p ∈ K → q ∈ K →
      (∀ L ⊆ K, IsCompact L → IsConnected L → p ∈ L → q ∈ L → L = K) →
      ∃ r : M → ↥K, IsMonotoneMap r ∧ ∀ x : ↥K, (r x.val).val = x.val) →
    ∀ K : Set M, IsCompact K → IsConnected K → p ∈ K →
      ∃ r : M → ↥K, IsMonotoneMap r ∧ ∀ x : ↥K, (r x.val).val = x.val

/-- Rogers's question on arcs in Type 2 homogeneous curves
[pearl-2003-topology-proceedings-problems, Contributed Problems F19, p. 28; Type A (ZFC)]. Does
every Type 2 curve (1-dimensional, aposyndetic, non-locally connected, homogeneous metric
continuum) contain an arc? -/
def PearlF19TypeTwoHomogeneousCurveContainsArc : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → CoveringDimLe 1 X → ¬ CoveringDimLe 0 X →
    IsHomogeneousSpace X → IsAposyndeticContinuum X → ¬ LocallyConnectedSpace X →
    ∃ e : unitInterval → X, IsEmbedding e

/-- Rogers's decomposition question for indecomposable cyclic homogeneous curves
[pearl-2003-topology-proceedings-problems, Contributed Problems F21, p. 28; Type A (ZFC)]. Does
every indecomposable, homogeneous, non-tree-like curve that is not a solenoid admit a
continuous decomposition into tree-like continua whose quotient is a solenoid? -/
def PearlF21IndecompCyclicHomogCurveSolenoidDecomp : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → CoveringDimLe 1 X → ¬ CoveringDimLe 0 X →
    IsIndecomposableContinuum X → IsHomogeneousSpace X →
    ¬ IsTreeLikeContinuum X → ¬ IsSolenoid X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (q : X → Y),
      IsSolenoid Y ∧ Continuous q ∧ IsOpenMap q ∧ IsClosedMap q ∧ Surjective q ∧
      ∀ y : Y, IsTreeLikeContinuum ↥(q ⁻¹' {y})

/-- Rogers's question on weak chainability of tree-like homogeneous curves
[pearl-2003-topology-proceedings-problems, Contributed Problems F23, p. 28; Type A (ZFC)]. Is
every homogeneous tree-like metric continuum weakly chainable? -/
def PearlF23HomogeneousTreeLikeCurveWeaklyChainable : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsTreeLikeContinuum X → IsHomogeneousSpace X → IsWeaklyChainableContinuum X

/-- F. B. Jones's question on hereditary equivalence of tree-like homogeneous curves
[pearl-2003-topology-proceedings-problems, Contributed Problems F24, p. 29; Type A (ZFC)]. Is
every homogeneous tree-like metric continuum hereditarily equivalent? -/
def PearlF24HomogeneousTreeLikeCurveHereditarilyEq : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsTreeLikeContinuum X → IsHomogeneousSpace X → IsHereditarilyEquivalent X

/-- Rogers's question on aposyndesis of higher-dimensional decomposable homogeneous continua
[pearl-2003-topology-proceedings-problems, Contributed Problems F25, p. 29; Type A (ZFC)]. Is
every decomposable homogeneous metric continuum of covering dimension greater than `1`
aposyndetic? -/
def PearlF25DecomposableHomogeneousDimGtOneAposyndet : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsDecomposableContinuum X → IsHomogeneousSpace X →
    ¬ CoveringDimLe 1 X → IsAposyndeticContinuum X

/-- Rogers's question on elements of Jones's aposyndetic decomposition
[pearl-2003-topology-proceedings-problems, Contributed Problems F27, p. 29; Type A (ZFC)]. For
every decomposable homogeneous non-aposyndetic metric continuum `X`, must every element `T({x})`
of Jones's aposyndetic decomposition be hereditarily indecomposable? -/
def PearlF27JonesAposyndeticDecompElementsHi : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsDecomposableContinuum X → IsHomogeneousSpace X →
    ¬ IsAposyndeticContinuum X →
    ∀ x : X,
      let Lx : Set X :=
        {y : X | ∀ K : Set X, IsCompact K → IsConnected K → y ∈ interior K → x ∈ K}
      IsHereditarilyIndecomposable ↥Lx

/-- Rogers's question on homeomorphism-invariant decompositions of homogeneous curves
[pearl-2003-topology-proceedings-problems, Contributed Problems F28, p. 29; Type A (ZFC)]. If
`𝒢` is a partition of a homogeneous curve `X` into proper nondegenerate subcontinua respected
by every autohomeomorphism of `X`, must every member of `𝒢` be hereditarily indecomposable? -/
def PearlF28HomeoInvariantPartitionHomogCurveHi : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (𝒢 : Set (Set X)),
    IsMetricContinuum X → CoveringDimLe 1 X → ¬ CoveringDimLe 0 X → IsHomogeneousSpace X →
    (∀ G ∈ 𝒢, IsCompact G ∧ IsConnected G ∧ G.Nontrivial ∧ G ≠ univ) →
    𝒢.PairwiseDisjoint id → ⋃₀ 𝒢 = univ →
    (∀ h : X ≃ₜ X, ∀ G₁ ∈ 𝒢, ∀ G₂ ∈ 𝒢, h '' G₁ = G₂ ∨ Disjoint (h '' G₁) G₂) →
    ∀ G ∈ 𝒢, IsHereditarilyIndecomposable ↥G

/-- Nyikos's ZFC question on locally connected continua without locally connected closure bases
[pearl-2003-topology-proceedings-problems, Contributed Problems F29, p. 29; Type A (ZFC)]. Does
there exist in ZFC a locally connected continuum admitting no basis of open sets with locally
connected closures? -/
def PearlF29LocallyConnectedContinuumNoLcClosureBase : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsContinuum X ∧ LocallyConnectedSpace X ∧
    ¬ ∃ B : Set (Set X), IsTopologicalBasis B ∧ ∀ U ∈ B, LocallyConnectedSpace ↥(closure U)

/-- Macías's question on components versus continuum components in universal covers of
homogeneous continua [pearl-2003-topology-proceedings-problems, Contributed Problems F34, p. 29;
Type A (ZFC)]. For a homogeneous continuum `X` embedded in `S¹ × Q` lifted along the universal
covering `σ : ℝ × Q → S¹ × Q` to `X̃ = σ⁻¹(X)`, do the connected components and continuum
components of `X̃` coincide? -/
def PearlF34CoveringHomogContinuumComponentsEqCont : Prop :=
  let Q := ℕ → unitInterval
  ∀ (p : ℝ → Circle) (X : Set (Circle × Q)),
    Continuous p → IsOpenMap p → Surjective p →
    (∀ t s : ℝ, p t = p s ↔ ∃ k : ℤ, t - s = (k : ℝ)) →
    IsMetricContinuum ↥X → IsHomogeneousSpace ↥X →
    let σ : ℝ × Q → Circle × Q := fun z => (p z.1, z.2)
    let Xtilde : Set (ℝ × Q) := σ ⁻¹' X
    ∀ a b : ↥Xtilde, connectedComponent a = connectedComponent b →
      ∃ K : Set ↥Xtilde, IsCompact K ∧ IsConnected K ∧ a ∈ K ∧ b ∈ K

/-- Macías's question on images of covering components in composants of homogeneous continua
[pearl-2003-topology-proceedings-problems, Contributed Problems F35, p. 29; Type A (ZFC)]. If
`K̃` is a connected component of `X̃ = σ⁻¹(X)` whose projection `σ(K̃)` is a proper subset of `X`,
must `σ(K̃)` lie inside a single composant of `X`? -/
def PearlF35CoveringComponentImageInComposant : Prop :=
  let Q := ℕ → unitInterval
  ∀ (p : ℝ → Circle) (X : Set (Circle × Q)),
    Continuous p → IsOpenMap p → Surjective p →
    (∀ t s : ℝ, p t = p s ↔ ∃ k : ℤ, t - s = (k : ℝ)) →
    IsMetricContinuum ↥X → IsHomogeneousSpace ↥X →
    let σ : ℝ × Q → Circle × Q := fun z => (p z.1, z.2)
    let Xtilde : Set (ℝ × Q) := σ ⁻¹' X
    ∀ a : ↥Xtilde,
      let Im : Set (Circle × Q) := σ '' ((Subtype.val : ↥Xtilde → ℝ × Q) '' connectedComponent a)
      Im ≠ X → ∃ x ∈ X, ∀ y ∈ Im,
        ∃ K : Set (Circle × Q), K ⊂ X ∧ IsCompact K ∧ IsConnected K ∧ x ∈ K ∧ y ∈ K

/-- Hagopian's problem on the fixed-point property for cones over tree-like continua
[pearl-2003-topology-proceedings-problems, Contributed Problems F38, p. 30; Type A (ZFC)]. Does
the cone over every tree-like metric continuum have the fixed-point property? -/
def PearlF38ConeOverTreeLikeContinuumFPP : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTreeLikeContinuum X →
    HasFixedPointProperty (OnePoint (X × ↥(Set.Ico (0 : ℝ) 1)))

/-- Lysko's problem on 2-dimensional contractible continua with fixed-point-free homeomorphisms
[pearl-2003-topology-proceedings-problems, Contributed Problems F40, p. 30; Type A (ZFC)]. Does
there exist a 2-dimensional contractible metric continuum admitting a fixed-point-free
autohomeomorphism? -/
def PearlF40TwoDimContractibleContinuumFpfHomeo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ CoveringDimLe 2 X ∧ ¬ CoveringDimLe 1 X ∧
    (∃ (x₀ : X) (H : X × unitInterval → X),
      Continuous H ∧ (∀ x, H (x, 0) = x) ∧ ∀ x, H (x, 1) = x₀) ∧
    ∃ h : X ≃ₜ X, ∀ x : X, h x ≠ x

/-- Hagopian's problem on products of simply connected plane continua with `[0, 1]`
[pearl-2003-topology-proceedings-problems, Contributed Problems F42, p. 30; Type A (ZFC)]. If
`M` is a simply connected plane continuum, does `M × [0, 1]` have the fixed-point property? -/
def PearlF42SimplyConnectedPlaneContinuumTimesArcFPP : Prop :=
  ∀ M : Set (ℝ × ℝ), IsMetricContinuum ↥M →
    (∀ γ : Circle → ↥M, Continuous γ →
      ∃ (x₀ : ↥M) (H : Circle × unitInterval → ↥M),
        Continuous H ∧ (∀ z, H (z, 0) = γ z) ∧ ∀ z, H (z, 1) = x₀) →
    HasFixedPointProperty (↥M × unitInterval)

/-- Seaquist's problem on continuous decompositions of the 2-disk into pseudo-arcs
[pearl-2003-topology-proceedings-problems, Contributed Problems F43, p. 30; Type A (ZFC)]. Does
there exist a continuous decomposition of the closed 2-disk into pseudo-arcs? -/
def PearlF43ContinuousDecompositionDiskPseudoArcs : Prop :=
  let D2 := {p : ℝ × ℝ // p.1 ^ 2 + p.2 ^ 2 ≤ 1}
  ∃ (Y : Type) (_ : TopologicalSpace Y) (q : D2 → Y),
    T2Space Y ∧ Continuous q ∧ IsOpenMap q ∧ IsClosedMap q ∧ Surjective q ∧
    ∀ y : Y, Nonempty (↥(q ⁻¹' {y}) ≃ₜ PseudoArcConstruction.Space)

/-- Rogers's problem on continua inside the homeomorphism group of a higher-dimensional
hereditarily indecomposable continuum [pearl-2003-topology-proceedings-problems, Contributed
Problems F44, p. 30; Type A (ZFC)]. For a hereditarily indecomposable metric continuum `M` of
covering dimension `> 1`, can `Homeo(M)` contain a nontrivial continuum? -/
def PearlF44HigherDimHiContinuumHomeoContainsCont : Prop :=
  ∃ (M : Type) (_ : TopologicalSpace M),
    IsMetricContinuum M ∧ IsHereditarilyIndecomposable M ∧ ¬ CoveringDimLe 1 M ∧
    let HomeoM := {f : C(M, M) // Bijective (f : M → M)}
    ∃ K : Set HomeoM, IsContinuum ↥K

/-- Seaquist's problem on continuous plane decompositions into acyclic arc-covered continua
[pearl-2003-topology-proceedings-problems, Contributed Problems F46, p. 30; Type A (ZFC)]. Does
there exist a continuous decomposition of `ℝ²` into tree-like continua such that every point
lies on an arc contained in its decomposition element? -/
def PearlF46ContinuousDecompPlaneAcyclicArcs : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (q : ℝ × ℝ → Y),
    T2Space Y ∧ Continuous q ∧ IsOpenMap q ∧ IsClosedMap q ∧ Surjective q ∧
    (∀ y : Y, IsTreeLikeContinuum ↥(q ⁻¹' {y})) ∧
    ∀ x : ℝ × ℝ, ∃ e : unitInterval → ℝ × ℝ,
      IsEmbedding e ∧ x ∈ range e ∧ range e ⊆ q ⁻¹' {q x}

/-- Mauldin–Brechner problem on extendable equicontinuous homeomorphisms of plane continua
[pearl-2003-topology-proceedings-problems, Contributed Problems G1, p. 30; Type A (ZFC)]. Let
`K ⊆ ℝ²` be a locally connected nonseparating plane continuum not homeomorphic to the 2-disk.
Must every equicontinuous self-homeomorphism of `K` extending to `ℝ²` be periodic? -/
def PearlG01ExtendableEcHomeoPlaneContinuumPeriodic : Prop :=
  let D2 := {p : ℝ × ℝ // p.1 ^ 2 + p.2 ^ 2 ≤ 1}
  ∀ (K : Set (ℝ × ℝ)) (h : ↥K ≃ₜ ↥K) (htilde : (ℝ × ℝ) ≃ₜ (ℝ × ℝ)),
    IsNonseparatingPlaneContinuum K → LocallyConnectedSpace ↥K → ¬ Nonempty (↥K ≃ₜ D2) →
    (∀ x : ↥K, htilde x.val = (h x).val) →
    (∀ (x : ↥K) (ε : ℝ), 0 < ε → ∃ δ : ℝ, 0 < δ ∧
      ∀ y : ↥K, dist x.val y.val < δ →
        ∀ n : ℕ, dist ((h^[n] x).val) ((h^[n] y).val) < ε ∧
                 dist ((h.symm^[n] x).val) ((h.symm^[n] y).val) < ε) →
    ∃ m : ℕ, 0 < m ∧ ∀ x : ↥K, h^[m] x = x

/-- Petrus's problem on monotonicity of decomposability across Whitney levels
[pearl-2003-topology-proceedings-problems, Contributed Problems G6, p. 31; Type A (ZFC)]. For a
Whitney map `μ` on the hyperspace `C(X)` of a metric continuum `X`, if `μ⁻¹(t₀)` is
decomposable, must `μ⁻¹(t)` be decomposable for every `t` with `t₀ ≤ t < μ(X)`? -/
def PearlG06WhitneyLevelDecomposabilityMonotone : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (μ : SubcontinuumHyperspace X → ℝ) (t₀ t : ℝ),
    IsMetricContinuum X → Continuous μ →
    (∀ K, 0 ≤ μ K) →
    (∀ (x : X) (K : SubcontinuumHyperspace X), K.val.val = {x} → μ K = 0) →
    (∀ A B : SubcontinuumHyperspace X, A.val.val ⊂ B.val.val → μ A < μ B) →
    t₀ ≤ t →
    (∀ U : SubcontinuumHyperspace X, U.val.val = univ → t < μ U) →
    IsDecomposableContinuum ↥(μ ⁻¹' {t₀}) → IsDecomposableContinuum ↥(μ ⁻¹' {t})

/-- Grace's problem on monotonely refinable maps between regular curves of finite order
[pearl-2003-topology-proceedings-problems, Contributed Problems G8, p. 31; Type A (ZFC)]. Does
there exist a monotonely refinable surjection from a regular curve of finite order onto a
non-homeomorphic regular curve of finite order? -/
def PearlG08MonotonelyRefinableMapRegularCurves : Prop :=
  let IsFinOrderCurve (Z : Type) [TopologicalSpace Z] : Prop :=
    IsMetricContinuum Z ∧ ∀ x : Z, ∃ n : ℕ, ∀ U : Set Z, IsOpen U → x ∈ U →
      ∃ V : Set Z, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ (frontier V).Finite ∧ (frontier V).ncard ≤ n
  ∃ (X Y : Type) (_ : MetricSpace X) (_ : MetricSpace Y) (f : X → Y),
    IsFinOrderCurve X ∧ IsFinOrderCurve Y ∧ ¬ Nonempty (X ≃ₜ Y) ∧
    Continuous f ∧ Surjective f ∧
    ∀ ε : ℝ, 0 < ε → ∃ g : X → Y, IsMonotoneMap g ∧
      (∀ x : X, dist (f x) (g x) < ε) ∧
      ∀ y : Y, ∀ x₁ x₂ : X, g x₁ = y → g x₂ = y → dist x₁ x₂ < ε

/-- Hagopian's problem on continuous images of lambda-connected plane continua
[pearl-2003-topology-proceedings-problems, Contributed Problems G9, p. 31; Type A (ZFC)]. Is
every continuous Hausdorff image of a lambda-connected plane continuum lambda-connected? -/
def PearlG09ContinuousImageLambdaConnectedPlaneCont : Prop :=
  let IsLambdaConnected (Z : Type) [TopologicalSpace Z] : Prop :=
    IsMetricContinuum Z ∧ ∀ x y : Z, x ≠ y →
      ∃ K : Set Z, IsCompact K ∧ IsConnected K ∧ x ∈ K ∧ y ∈ K ∧ IsHereditarilyDecomposable ↥K
  ∀ (K : Set (ℝ × ℝ)) (Y : Type) [TopologicalSpace Y] (f : ↥K → Y),
    IsLambdaConnected ↥K → IsMetricContinuum Y → Continuous f → Surjective f →
    IsLambdaConnected Y

/-- Gibson's problem on the Cantor intermediate value property for extendable connectivity
functions [pearl-2003-topology-proceedings-problems, Contributed Problems G14, p. 31;
Type A (ZFC)]. Must every connectivity function `f : I → I` extending to a connectivity
function `I² → I` satisfy the Cantor intermediate value property (CIVP)? -/
def PearlG14ExtendableConnectivityFunctionHasCivp : Prop :=
  let IsConnFn {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (g : A → B) : Prop :=
    ∀ C : Set A, IsConnected C → IsConnected ((fun a => (a, g a)) '' C)
  ∀ (f : unitInterval → unitInterval) (F : unitInterval × unitInterval → unitInterval),
    IsConnFn f → IsConnFn F → (∀ t : unitInterval, F (t, 0) = f t) →
    ∀ (x y : unitInterval) (K : Set unitInterval),
      x < y → Nonempty (↥K ≃ₜ (ℕ → Bool)) →
      (∀ z ∈ K, (f x < z ∧ z < f y) ∨ (f y < z ∧ z < f x)) →
      ∃ C : Set unitInterval, Nonempty (↥C ≃ₜ (ℕ → Bool)) ∧
        (∀ t ∈ C, x < t ∧ t < y) ∧ f '' C ⊆ K

/-- Rogers's problem on primitively stable homeomorphisms of homogeneous continua
[pearl-2003-topology-proceedings-problems, Contributed Problems G16, p. 32; Type A (ZFC)]. Does
every homogeneous metric continuum admit a non-identity autohomeomorphism that equals the
identity on some nonempty open subset? -/
def PearlG16HomogeneousContinuumPrimitivelyStable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsMetricContinuum X → IsHomogeneousSpace X →
    ∃ (h : X ≃ₜ X) (U : Set X),
      (∃ x : X, h x ≠ x) ∧ IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, h x = x

/-- Barge / Kennedy problem on weakly homogeneous planar continua with dense periodic points
[pearl-2003-topology-proceedings-problems, Contributed Problems G25, p. 33; Type A (ZFC)]. Does
there exist a planar metric continuum `X` that is weakly homogeneous and such that every
autohomeomorphism of `X` has a dense set of periodic points? -/
def PearlG25WeaklyHomogPlanarDensePeriodicPoints : Prop :=
  ∃ (K : Set (ℝ × ℝ)), IsMetricContinuum ↥K ∧
    (∀ x y : ↥K, ∃ f : ↥K → ↥K, Continuous f ∧ Surjective f ∧ f x = y) ∧
    ∀ h : ↥K ≃ₜ ↥K, Dense {x : ↥K | ∃ n : ℕ, 0 < n ∧ h^[n] x = x}

/-- Kennedy's problem on homogeneous continua whose non-identity homeomorphisms are all
transitive [pearl-2003-topology-proceedings-problems, Contributed Problems G26, p. 33;
Type A (ZFC)]. Does there exist a homogeneous metric continuum `X` such that every non-identity
autohomeomorphism of `X` has a dense orbit? -/
def PearlG26HomogeneousContinuumAllNonIdTransitive : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsMetricContinuum X ∧ IsHomogeneousSpace X ∧
    ∀ h : X ≃ₜ X, (∃ x : X, h x ≠ x) →
      ∃ x₀ : X, Dense (range (fun n : ℕ => h^[n] x₀) ∪ range (fun n : ℕ => h.symm^[n] x₀))

/-- Kennedy's problem on homogeneous continua with a transitive homeomorphism and dense periodic
points for every homeomorphism [pearl-2003-topology-proceedings-problems, Contributed Problems
G27, p. 33; Type A (ZFC)]. Does there exist a homogeneous metric continuum admitting a
transitive autohomeomorphism in which every autohomeomorphism has a dense set of periodic
points? -/
def PearlG27HomogeneousContinuumTransitiveDensePer : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsMetricContinuum X ∧ IsHomogeneousSpace X ∧
    (∃ (h : X ≃ₜ X) (x₀ : X),
      Dense (range (fun n : ℕ => h^[n] x₀) ∪ range (fun n : ℕ => h.symm^[n] x₀))) ∧
    ∀ h : X ≃ₜ X, Dense {x : X | ∃ n : ℕ, 0 < n ∧ h^[n] x = x}

/-- Kennedy's problem on homogeneous continua whose non-identity homeomorphisms contract proper
open sets [pearl-2003-topology-proceedings-problems, Contributed Problems G28, p. 33;
Type A (ZFC)]. Does there exist a homogeneous metric continuum `X` such that every non-identity
autohomeomorphism `h` maps some nonempty proper open set strictly into itself? -/
def PearlG28HomogContinuumNonIdProperInvariantOpen : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsMetricContinuum X ∧ IsHomogeneousSpace X ∧
    ∀ h : X ≃ₜ X, (∃ x : X, h x ≠ x) →
      ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ U ≠ univ ∧ h '' U ⊂ U

/-- Grace's problem on proximately refinable images of `θ_n`-continua
[pearl-2003-topology-proceedings-problems, Contributed Problems G28 (Grace), p. 33;
Type A (ZFC)]. If `X` is a `θ_n`-continuum and `f : X → Y` is a proximately refinable
surjection, must `Y` be a `θ_{2n}`-continuum? -/
def PearlG28ProximatelyRefinableImageThetaN : Prop :=
  let IsThetaN (Z : Type) [TopologicalSpace Z] (k : ℕ) : Prop :=
    IsMetricContinuum Z ∧ ∀ K : Set Z, IsCompact K → IsConnected K →
      #{C : Set ↥(Kᶜ) | ∃ x : ↥(Kᶜ), C = connectedComponent x} ≤ (k : Cardinal.{0})
  ∀ (n : ℕ) (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y),
    IsThetaN X n → IsMetricContinuum Y → Continuous f → Surjective f →
    (∀ ε : ℝ, 0 < ε → ∃ g : X → Y, Surjective g ∧
      (∀ x : X, dist (f x) (g x) < ε) ∧
      (∀ y : Y, ∀ x₁ x₂ : X, g x₁ = y → g x₂ = y → dist x₁ x₂ < ε) ∧
      ∀ K : Set X, IsCompact K → IsConnected K →
        ∃ L : Set Y, IsCompact L ∧ IsConnected L ∧ g '' K ⊆ L ∧
          ∀ y ∈ L, ∃ x ∈ K, dist (g x) y < ε) →
    IsThetaN Y (2 * n)

/-- Garity's problem on `LC^∞` homogeneous compact metric spaces being 2-homogeneous
[pearl-2003-topology-proceedings-problems, Contributed Problems G31 & H40, pp. 33 & 37;
Type A (ZFC)]. If a homogeneous compact metric space is locally `n`-connected for every `n`,
must it be 2-homogeneous? -/
def PearlG31HomogeneousCompactMetricLcInfTwoHomog : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → MetrizableSpace X → IsHomogeneousSpace X →
    (∀ (k : ℕ) (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
        let Sk := {v : Fin (k + 1) → ℝ // Finset.univ.sum (fun i => (v i) ^ 2) = 1}
        let Dk := {v : Fin (k + 1) → ℝ // Finset.univ.sum (fun i => (v i) ^ 2) ≤ 1}
        ∀ g : Sk → ↥V, Continuous g →
          ∃ G : Dk → ↥U, Continuous G ∧
            ∀ v : Sk, (G ⟨v.val, le_of_eq v.property⟩).val = (g v).val) →
    IsTwoHomogeneous X

/-- Haywood's problem on universal maps from non-tree finite graphs
[pearl-2003-topology-proceedings-problems, Contributed Problems G32, p. 33; Type A (ZFC)]. Can
there exist a universal continuous map `f : G → G'` between finite graphs where `G` is not a
tree (contains a simple closed curve)? -/
def PearlG32UniversalMapFromNonTreeGraphToGraph : Prop :=
  let IsFiniteGraph (Z : Type) [TopologicalSpace Z] : Prop :=
    IsMetricContinuum Z ∧ ∃ (m : ℕ) (A : Fin m → Set Z),
      (∀ i, Nonempty (↥(A i) ≃ₜ unitInterval)) ∧ (⋃ i, A i) = univ ∧
      ∀ i j, i ≠ j → (A i ∩ A j).Finite
  ∃ (G G' : Type) (_ : TopologicalSpace G) (_ : TopologicalSpace G') (f : G → G'),
    IsFiniteGraph G ∧ IsFiniteGraph G' ∧ (∃ c : Circle → G, IsEmbedding c) ∧ IsUniversalMap f

/-- Charatonik–Charatonik problem on confluent maps to Peano continua that are not weakly
arc-preserving [pearl-2003-topology-proceedings-problems, Contributed Problems G34, p. 34;
Type A (ZFC)]. Does there exist an arcwise connected, unicoherent, 1-dimensional metric
continuum `X` and a confluent surjection `f : X → Y` onto a Peano continuum `Y` that is not
weakly arc-preserving? -/
def PearlG34ConfluentMapToPeanoNotWeaklyArcPres : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y) (f : X → Y),
    IsMetricContinuum X ∧ ArcConnectedSpace X ∧ IsUnicoherent X ∧
    CoveringDimLe 1 X ∧ ¬ CoveringDimLe 0 X ∧ IsPeanoContinuum Y ∧ IsConfluentMap f ∧
    ¬ ∃ X' : Set X, IsCompact X' ∧ IsConnected X' ∧ ArcConnectedSpace ↥X' ∧
      f '' X' = univ ∧ ∀ A : Set X, A ⊆ X' → Nonempty (↥A ≃ₜ unitInterval) →
        (f '' A).Subsingleton ∨ Nonempty (↥(f '' A) ≃ₜ unitInterval)

/-- Charatonik–Charatonik problem on universality of weakly arc-preserving maps onto dendroids
[pearl-2003-topology-proceedings-problems, Contributed Problems G36, p. 34; Type A (ZFC)]. Is
every weakly arc-preserving continuous surjection from a metric continuum onto a dendroid
universal? -/
def PearlG36WeaklyArcPreservingOntoDendroidUniv : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsMetricContinuum X → IsDendroid Y → Continuous f → Surjective f →
    (∃ X' : Set X, IsCompact X' ∧ IsConnected X' ∧ ArcConnectedSpace ↥X' ∧
      f '' X' = univ ∧ ∀ A : Set X, A ⊆ X' → Nonempty (↥A ≃ₜ unitInterval) →
        (f '' A).Subsingleton ∨ Nonempty (↥(f '' A) ≃ₜ unitInterval)) →
    IsUniversalMap f

/-- Charatonik–Charatonik problem on universality of confluent maps onto dendroids
[pearl-2003-topology-proceedings-problems, Contributed Problems G37, p. 34; Type A (ZFC)]. Is
every confluent mapping from a metric continuum onto a dendroid universal? -/
def PearlG37ConfluentMapOntoDendroidIsUniversal : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsMetricContinuum X → IsDendroid Y → IsConfluentMap f → IsUniversalMap f

/-- Charatonik–Charatonik problem on monotone preservation of the semi-Kelley property
[pearl-2003-topology-proceedings-problems, Contributed Problems G38, p. 34; Type A (ZFC)]. Do
monotone mappings between metric continua preserve the semi-Kelley property? -/
def PearlG38MonotoneMapPreservesSemiKelley : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsSemiKelleyContinuum X → IsMetricContinuum Y → IsMonotoneMap f → IsSemiKelleyContinuum Y

/-- Charatonik–Charatonik problem on open preservation of the semi-Kelley property
[pearl-2003-topology-proceedings-problems, Contributed Problems G38, p. 34; Type A (ZFC)]. Do
open continuous surjections between metric continua preserve the semi-Kelley property? -/
def PearlG38OpenMapPreservesSemiKelley : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsSemiKelleyContinuum X → IsMetricContinuum Y → Continuous f → IsOpenMap f → Surjective f →
    IsSemiKelleyContinuum Y

/-- Charatonik–Charatonik problem on uniform limits of semi-confluent maps onto Kelley continua
[pearl-2003-topology-proceedings-problems, Contributed Problems G39, p. 34; Type A (ZFC)]. If
`Y` has the property of Kelley and `f : X → Y` is a uniform limit of semi-confluent surjections
from a metric continuum `X` onto `Y`, must `f` be semi-confluent? -/
def PearlG39UniformLimitSemiConfluentOntoKelley : Prop :=
  ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y) (g : ℕ → X → Y),
    IsMetricContinuum X → HasPropertyOfKelley Y → (∀ n, IsSemiConfluentMap (g n)) →
    (∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, ∀ x : X, dist (g n x) (f x) < ε) →
    IsSemiConfluentMap f

/-! ## Section 6: Homogeneity, General Mappings, Infinite-Dim, Actions & Connectedness (H–K) -/

/-- Nyikos's Hurewicz-type dimension-raising problem for `ind` under perfect maps on metric
spaces [pearl-2003-topology-proceedings-problems, Contributed Problems H1, p. 35; Type A (ZFC)].
If `f : X → Y` is a perfect map between metrizable spaces with `ind(f⁻¹(y)) ≤ n` for all `y`
and `ind(Y) ≤ m`, must `ind(X) ≤ m + n`? -/
def PearlH01PerfectMapMetricSmallIndDimRaising : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) (m n : ℕ),
    MetrizableSpace X → MetrizableSpace Y → IsPerfectMap f →
    SmallInductiveDimLe m Y → (∀ y : Y, SmallInductiveDimLe n ↥(f ⁻¹' {y})) →
    SmallInductiveDimLe (m + n) X

/-- Janos's linearization problem for isometries of finite-dimensional compact metric spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems H2, p. 35; Type A (ZFC)]. Does
every surjective isometry `f` of a compact finite-dimensional metric space `X` conjugate via a
topological embedding into some `ℝ^m` to a linear map on `ℝ^m`? -/
def PearlH02CompactFiniteDimIsometryLinearizes : Prop :=
  ∀ (X : Type) [MetricSpace X] (f : X → X) (d : ℕ),
    CompactSpace X → CoveringDimLe d X → Isometry f → Surjective f →
    ∃ (m : ℕ) (i : X → (Fin m → ℝ)) (L : (Fin m → ℝ) → (Fin m → ℝ)),
      IsEmbedding i ∧ (∀ u v, L (u + v) = L u + L v) ∧
      (∀ (c : ℝ) (u : Fin m → ℝ), L (c • u) = c • L u) ∧
      ∀ x : X, L (i x) = i (f x)

/-- Aull's problem on preservation of `γ`-spaces under open compact maps
[pearl-2003-topology-proceedings-problems, Contributed Problems H3, p. 35; Type A (ZFC)]. Are
regular `T₁` `γ`-spaces preserved under open compact continuous surjections? -/
def PearlH03OpenCompactMapPreservesGammaSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    RegularSpace X → T1Space X → IsGammaTopSpace X → RegularSpace Y → T1Space Y →
    Continuous f → IsOpenMap f → Surjective f → (∀ y : Y, IsCompact (f ⁻¹' {y})) →
    IsGammaTopSpace Y

/-- Aull's problem on preservation of quasi-metrizable spaces under open compact maps
[pearl-2003-topology-proceedings-problems, Contributed Problems H3, p. 35; Type A (ZFC)]. Are
regular `T₁` quasi-metrizable spaces preserved under open compact continuous surjections? -/
def PearlH03OpenCompactMapPreservesQuasiMetrizable : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    RegularSpace X → T1Space X → IsQuasiMetrizable X → RegularSpace Y → T1Space Y →
    Continuous f → IsOpenMap f → Surjective f → (∀ y : Y, IsCompact (f ⁻¹' {y})) →
    IsQuasiMetrizable Y

/-- Aull's problem on preservation of orthobases under open compact maps
[pearl-2003-topology-proceedings-problems, Contributed Problems H3, p. 35; Type A (ZFC)]. Are
regular `T₁` spaces with orthobases preserved under open compact continuous surjections? -/
def PearlH03OpenCompactMapPreservesOrthobase : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    RegularSpace X → T1Space X → HasOrthobase X → RegularSpace Y → T1Space Y →
    Continuous f → IsOpenMap f → Surjective f → (∀ y : Y, IsCompact (f ⁻¹' {y})) →
    HasOrthobase Y

/-- van Douwen's problem on homogeneous zero-dimensional separable metric spaces with the
homeomorphism fixed-point property [pearl-2003-topology-proceedings-problems, Contributed
Problems H5, p. 35; Type A (ZFC)]. Does there exist a nondegenerate homogeneous
zero-dimensional separable metrizable space in which every autohomeomorphism has a fixed
point? -/
def PearlH05HomogeneousZeroDimSepMetricHomeoFPP : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧ SeparableSpace X ∧ MetrizableSpace X ∧ ZeroDimensionalSpace X ∧
    IsHomogeneousSpace X ∧ HasFixedPointPropertyForHomeos X

/-- van Douwen's problem on infinite homogeneous compact zero-dimensional spaces with the
homeomorphism fixed-point property [pearl-2003-topology-proceedings-problems, Contributed
Problems H6, p. 35; Type A (ZFC)]. Does there exist an infinite homogeneous compact
zero-dimensional Hausdorff space in which every autohomeomorphism has a fixed point? -/
def PearlH06InfiniteHomogCompactZeroDimHomeoFPP : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ CompactSpace X ∧ T2Space X ∧ ZeroDimensionalSpace X ∧
    IsHomogeneousSpace X ∧ HasFixedPointPropertyForHomeos X

/-- van Douwen's problem on rigid analytic zero-dimensional separable metrizable spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems H7, p. 35; Type A (ZFC)]. Does
there exist a nondegenerate rigid zero-dimensional analytic separable metrizable space? -/
def PearlH07RigidZeroDimAnalyticSeparableMetric : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Nontrivial X ∧ SeparableSpace X ∧ MetrizableSpace X ∧ ZeroDimensionalSpace X ∧
    (∃ f : (ℕ → ℕ) → X, Continuous f ∧ Surjective f) ∧
    ∀ h : X ≃ₜ X, ∀ x : X, h x = x

/-- Ball–Yokura problem on factoring continuous real functions on one-point compactifications of
large discrete spaces [pearl-2003-topology-proceedings-problems, Contributed Problems H8, p. 35;
Type A (ZFC)]. For every infinite discrete space `κ`, does `C(α(κ), ℝ)` (on the one-point
compactification `α(κ)`) admit a subset `ℱ` of size at most `|κ|` such that every `g ∈ C(α(κ), ℝ)`
factors as `h ∘ f` with `f ∈ ℱ` and `h : ℝ → ℝ` continuous? -/
def PearlH08OnePointCompactDiscreteFunctionFactor : Prop :=
  ∀ (κ : Type) [TopologicalSpace κ], DiscreteTopology κ → Infinite κ →
    ∃ ℱ : Set C(OnePoint κ, ℝ), #ℱ ≤ #κ ∧
      ∀ g : C(OnePoint κ, ℝ), ∃ f ∈ ℱ, ∃ h : C(ℝ, ℝ), ∀ x : OnePoint κ, g x = h (f x)

/-- van Douwen's problem on subsets of `ℝ` with two dense order-automorphism orbits of different
cardinalities [pearl-2003-topology-proceedings-problems, Contributed Problems H9(2), p. 35;
Type A (ZFC)]. Does `ℝ` have a subset `L` whose order-automorphism orbits partition `L` into
exactly two dense subsets of different cardinalities? -/
def PearlH09RealSuborderTwoDenseAutoOrbitsDiffCard : Prop :=
  ∃ (L : Set ℝ) (x y : ↥L),
    let Orbit (a : ↥L) : Set ↥L := {b : ↥L | ∃ e : ↥L ≃o ↥L, e a = b}
    y ∉ Orbit x ∧ Orbit x ∪ Orbit y = univ ∧
    Dense (Orbit x) ∧ Dense (Orbit y) ∧ #(Orbit x) ≠ #(Orbit y)

/-- van Douwen's problem on irreducible continuous surjections from crowded compacta onto
continua [pearl-2003-topology-proceedings-problems, Contributed Problems H10, p. 36;
Type A (ZFC)]. Does every crowded compact Hausdorff space admit an irreducible continuous
surjection onto a continuum? -/
def PearlH10CrowdedCompactIrreducibleOntoContinuum : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X → (∀ x : X, ¬ IsOpen ({x} : Set X)) →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : X → Y),
      IsContinuum Y ∧ IsIrreducibleMap f

/-- van Douwen's ZFC problem on irreducible continuous surjections from `ℕ*` onto a continuum
[pearl-2003-topology-proceedings-problems, Contributed Problems H10, p. 36; Type A (ZFC)]. Does
`ℕ*` admit in ZFC an irreducible continuous surjection onto a continuum? -/
def PearlH10BetaNatRemainderIrreducibleOntoCont : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y) (f : BetaNatRemainder → Y),
    IsContinuum Y ∧ IsIrreducibleMap f

/-- van Douwen's problem on zero-dimensional `P'`-space irreducible preimages of compact
`P'`-spaces [pearl-2003-topology-proceedings-problems, Contributed Problems H11, p. 36;
Type A (ZFC)]. Is every nonempty compact Hausdorff `P'`-space an irreducible continuous image
of a compact zero-dimensional `P'`-space of the same weight? -/
def PearlH11CompactPPrimeIrreducibleImageZeroDim : Prop :=
  let IsPPrime (Z : Type) [TopologicalSpace Z] : Prop :=
    ∀ G : Set Z, IsGδ G → G.Nonempty → (interior G).Nonempty
  ∀ (X : Type) [TopologicalSpace X],
    Nonempty X → CompactSpace X → T2Space X → IsPPrime X →
    ∃ (Z : Type) (_ : TopologicalSpace Z) (f : Z → X),
      CompactSpace Z ∧ T2Space Z ∧ ZeroDimensionalSpace Z ∧ IsPPrime Z ∧
      topWeight Z = topWeight X ∧ IsIrreducibleMap f

/-- van Douwen's invariant-clopen problem for autohomeomorphisms of `U(κ)`
[pearl-2003-topology-proceedings-problems, Contributed Problems H12, p. 36; Type A (ZFC)]. For
every uncountable `κ` and every autohomeomorphism `h` of `U(κ)`, must there exist a nonempty
proper clopen subset `V ⊆ U(κ)` with `h '' V = V`? -/
def PearlH12UniformUltrafilterAutohomeoFixesClopen : Prop :=
  ∀ (κ : Type), (ℵ₀ : Cardinal.{0}) < #κ →
    ∀ h : SubuniformUltrafilterSpace κ #κ ≃ₜ SubuniformUltrafilterSpace κ #κ,
      ∃ V : Set (SubuniformUltrafilterSpace κ #κ),
        IsClopen V ∧ V.Nonempty ∧ V ≠ univ ∧ h '' V = V

/-- Kato's problem on refinable maps preserving countable-dimensionality
[pearl-2003-topology-proceedings-problems, Contributed Problems H13, p. 36; Type A (ZFC)]. Do
refinable continuous surjections between compact metric spaces preserve
countable-dimensionality? -/
def PearlH13RefinableMapPreservesCountableDim : Prop :=
  ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y),
    CompactSpace X → CompactSpace Y → IsCountableDimensional X →
    Continuous f → Surjective f →
    (∀ ε : ℝ, 0 < ε → ∃ g : X → Y, Continuous g ∧ Surjective g ∧
      (∀ x : X, dist (f x) (g x) < ε) ∧
      ∀ y : Y, ∀ x₁ x₂ : X, g x₁ = y → g x₂ = y → dist x₁ x₂ < ε) →
    IsCountableDimensional Y

/-- Koyama's problem on `c`-refinable maps preserving Haver's Property C
[pearl-2003-topology-proceedings-problems, Contributed Problems H14, p. 36; Type A (ZFC)]. Do
`c`-refinable maps between compact metric spaces preserve Haver's Property C? -/
def PearlH14CRefinableMapPreservesPropertyC : Prop :=
  let HasPropC (Z : Type) [TopologicalSpace Z] : Prop :=
    ∀ 𝒰 : ℕ → Set (Set Z), (∀ n, (∀ U ∈ 𝒰 n, IsOpen U) ∧ ⋃₀ 𝒰 n = univ) →
      ∃ 𝒱 : ℕ → Set (Set Z),
        (∀ n, (∀ V ∈ 𝒱 n, IsOpen V ∧ ∃ U ∈ 𝒰 n, V ⊆ U) ∧ (𝒱 n).PairwiseDisjoint id) ∧
        (⋃ n, ⋃₀ 𝒱 n) = univ
  ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y),
    CompactSpace X → CompactSpace Y → HasPropC X → Continuous f → Surjective f →
    (∀ ε : ℝ, 0 < ε → ∃ g : X → Y, Continuous g ∧ Surjective g ∧
      (∀ x : X, dist (f x) (g x) < ε) ∧
      ∀ y : Y, ∀ x₁ x₂ : X, g x₁ = y → g x₂ = y → dist x₁ x₂ < ε) →
    HasPropC Y

/-- Borges's problem on expansiveness extending from a gage to its generated full gage
[pearl-2003-topology-proceedings-problems, Contributed Problems H15, p. 36; Type A (ZFC)]. If a
self-map `f : X → X` is `(θ, ξ)`-expansive for a gage `θ` of pseudometrics, is it also
`(θ^{**}, ξ)`-expansive for the full gage `θ^{**}` generated by `θ`? -/
def PearlH15ExpansiveGageExtendsToFullGage : Prop :=
  ∀ (X : Type) [UniformSpace X] (θ : Set (X → X → ℝ)) (f : X → X) (ξ : ℝ),
    0 < ξ →
    (∀ p ∈ θ, (∀ x, p x x = 0) ∧ (∀ x y, 0 ≤ p x y) ∧ (∀ x y, p x y = p y x) ∧
      (∀ x y z, p x z ≤ p x y + p y z)) →
    (∀ E : Set (X × X), E ∈ uniformity X ↔
      ∃ (F : Finset (X → X → ℝ)) (ε : ℝ), 0 < ε ∧ (∀ p ∈ F, p ∈ θ) ∧
        {q : X × X | ∀ p ∈ F, p q.1 q.2 < ε} ⊆ E) →
    (∀ x y : X, x ≠ y → ∃ n : ℕ, ∃ p ∈ θ, ξ ≤ p (f^[n] x) (f^[n] y)) →
    ∀ x y : X, x ≠ y → ∃ n : ℕ, ∃ p : X → X → ℝ,
      (∀ a, p a a = 0) ∧ (∀ a b, 0 ≤ p a b) ∧ (∀ a b, p a b = p b a) ∧
      (∀ a b c, p a c ≤ p a b + p b c) ∧
      (∀ ε : ℝ, 0 < ε → {q : X × X | p q.1 q.2 < ε} ∈ uniformity X) ∧
      ξ ≤ p (f^[n] x) (f^[n] y)

/-- Borges's problem on surjectivity of continuous expansive maps on countably compact uniform
spaces [pearl-2003-topology-proceedings-problems, Contributed Problems H16, p. 36;
Type A (ZFC)]. Must every continuous `(θ, ξ)`-expansive self-map of a countably compact
Hausdorff uniform space be surjective? -/
def PearlH16CountablyCompactUniformExpansiveSurj : Prop :=
  ∀ (X : Type) [UniformSpace X] (θ : Set (X → X → ℝ)) (f : X → X) (ξ : ℝ),
    T2Space X → CountablyCompactSpace X → 0 < ξ → Continuous f →
    (∀ p ∈ θ, (∀ x, p x x = 0) ∧ (∀ x y, 0 ≤ p x y) ∧ (∀ x y, p x y = p y x) ∧
      (∀ x y z, p x z ≤ p x y + p y z)) →
    (∀ E : Set (X × X), E ∈ uniformity X ↔
      ∃ (F : Finset (X → X → ℝ)) (ε : ℝ), 0 < ε ∧ (∀ p ∈ F, p ∈ θ) ∧
        {q : X × X | ∀ p ∈ F, p q.1 q.2 < ε} ⊆ E) →
    (∀ x y : X, x ≠ y → ∃ n : ℕ, ∃ p ∈ θ, ξ ≤ p (f^[n] x) (f^[n] y)) →
    Surjective f

/-- Wilson's problem on fixed points of maps with generating sequences on countable compacta
[pearl-2003-topology-proceedings-problems, Contributed Problems H18, p. 36; Type A (ZFC)]. For
a countable compact metric space `A` and continuous surjection `g : A → A` admitting a
generating sequence in `A × [0, 1]`, must every fixed point of `g` lie in the last nonempty
Cantor–Bendixson derived set of `A`? -/
def PearlH18GeneratingSequenceFixedPointLastDerived : Prop :=
  ∀ (A : Type) [TopologicalSpace A] (g : A → A) (s : ℕ → A × unitInterval)
    (T : ↥(closure (range s)) → ↥(closure (range s)))
    (D : Ordinal.{0} → Set A) (α₀ : Ordinal.{0}),
    Countable A → CompactSpace A → MetrizableSpace A → Continuous g → Surjective g →
    (∀ a : A, (a, (0 : unitInterval)) ∈ closure (range s) ∧
      ∀ b ∈ closure (range s), b.2 = 0 → b ∈ closure (range s \ {b})) →
    (∀ b ∈ closure (range s), b.2 = 0 ↔ b ∈ closure (range s \ {b})) →
    Continuous T →
    (∀ n : ℕ, (T ⟨s n, subset_closure (mem_range_self n)⟩).val = s (n + 1)) →
    (∀ a : A, ∀ h : (a, (0 : unitInterval)) ∈ closure (range s),
      (T ⟨(a, 0), h⟩).val = (g a, 0)) →
    D 0 = univ →
    (∀ α : Ordinal.{0}, D (Order.succ α) = {x ∈ D α | x ∈ closure (D α \ {x})}) →
    (∀ α : Ordinal.{0}, 0 < α → (∀ β < α, Order.succ β < α) → D α = ⋂ β < α, D β) →
    (D α₀).Finite → (∀ β < α₀, (D β).Infinite) →
    ∀ p : A, g p = p → p ∈ D α₀

/-- Arhangel'skii's problem on convergent sequences in 2-homogeneous compacta
[pearl-2003-topology-proceedings-problems, Contributed Problems H31, p. 36; Type A (ZFC)]. Does
every infinite 2-homogeneous compact Hausdorff space contain a nontrivial convergent
sequence? -/
def PearlH31TwoHomogeneousCompactHasConvSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X → IsTwoHomogeneous X →
    HasNontrivialConvergentSequence X

/-- Arhangel'skii's problem on convergent sequences in countably dense homogeneous compacta
[pearl-2003-topology-proceedings-problems, Contributed Problems H31, p. 36; Type A (ZFC)]. Does
every infinite countably dense homogeneous compact Hausdorff space contain a nontrivial
convergent sequence? -/
def PearlH31CdhCompactHasConvSeq : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    Infinite X → CompactSpace X → T2Space X → IsCountablyDenseHomogeneous X →
    HasNontrivialConvergentSequence X

/-- Arhangel'skii's cellularity problem for 2-homogeneous compacta
[pearl-2003-topology-proceedings-problems, Contributed Problems H32, p. 36; Type A (ZFC)]. Does
there exist a 2-homogeneous compact Hausdorff space of cellularity strictly greater than `𝔠`? -/
def PearlH32TwoHomogeneousCompactCellularityGtC : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ T2Space X ∧ IsTwoHomogeneous X ∧ (𝔠 : Cardinal.{0}) < topCellularity X

/-- Arhangel'skii's problem on representing every compactum as a continuous image of a
2-homogeneous compactum [pearl-2003-topology-proceedings-problems, Contributed Problems H33,
p. 37; Type A (ZFC)]. Is every nonempty compact Hausdorff space a continuous image of a
2-homogeneous compact Hausdorff space? -/
def PearlH33EveryCompactImageTwoHomogCompact : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], Nonempty Y → CompactSpace Y → T2Space Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      CompactSpace X ∧ T2Space X ∧ IsTwoHomogeneous X ∧ Continuous f ∧ Surjective f

/-- Arhangel'skii's problem on first-countable compacta as images of first-countable homogeneous
compacta [pearl-2003-topology-proceedings-problems, Contributed Problems H34, p. 37;
Type A (ZFC)]. Is every nonempty first-countable compact Hausdorff space a continuous image of
a first-countable homogeneous compact Hausdorff space? -/
def PearlH34FirstCountableCompactImageFcHomog : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    Nonempty Y → CompactSpace Y → T2Space Y → FirstCountableTopology Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      CompactSpace X ∧ T2Space X ∧ FirstCountableTopology X ∧ IsHomogeneousSpace X ∧
      Continuous f ∧ Surjective f

/-- Arhangel'skii's problem on separable compacta as continuous images of CDH compacta
[pearl-2003-topology-proceedings-problems, Contributed Problems H35, p. 37; Type A (ZFC)]. Is
every nonempty separable compact Hausdorff space a continuous image of a countably dense
homogeneous compact Hausdorff space? -/
def PearlH35SeparableCompactImageOfCdhCompact : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    Nonempty Y → CompactSpace Y → T2Space Y → SeparableSpace Y →
    ∃ (X : Type) (_ : TopologicalSpace X) (f : X → Y),
      CompactSpace X ∧ T2Space X ∧ IsCountablyDenseHomogeneous X ∧ Continuous f ∧ Surjective f

/-- Arhangel'skii's problem on multiplying a zero-dimensional compactum to become homogeneous
[pearl-2003-topology-proceedings-problems, Contributed Problems H36, p. 37; Type A (ZFC)]. For
every zero-dimensional compact Hausdorff space `Y`, does there exist a nonempty compact
Hausdorff space `X` such that `X × Y` is homogeneous? -/
def PearlH36ZeroDimCompactProductFactorHomogeneous : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y],
    CompactSpace Y → T2Space Y → ZeroDimensionalSpace Y →
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ CompactSpace X ∧ T2Space X ∧ IsHomogeneousSpace (X × Y)

/-- Arhangel'skii's problem on multiplying a Tychonoff space to become 2-homogeneous
[pearl-2003-topology-proceedings-problems, Contributed Problems H37, p. 37; Type A (ZFC)]. For
every Tychonoff space `Y`, does there exist a nonempty Tychonoff space `X` such that `X × Y` is
2-homogeneous? -/
def PearlH37TychonoffProductFactorTwoHomogeneous : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], T35Space Y →
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ T35Space X ∧ IsTwoHomogeneous (X × Y)

/-- Garity's problem on low-dimensional `LC^n` homogeneous compacta that are not 2-homogeneous
[pearl-2003-topology-proceedings-problems, Contributed Problems H39 & R11, pp. 37 & 53;
Type A (ZFC)]. Does there exist `n : ℕ` and a homogeneous compact metric space of covering
dimension at most `n + 1` that is locally `n`-connected yet not 2-homogeneous? -/
def PearlH39HomogCompactMetricLcNDimLtNPlusTwo : Prop :=
  ∃ (n : ℕ) (X : Type) (_ : TopologicalSpace X),
    CompactSpace X ∧ MetrizableSpace X ∧ IsHomogeneousSpace X ∧
    CoveringDimLe (n + 1) X ∧ ¬ IsTwoHomogeneous X ∧
    ∀ (k : ℕ), k ≤ n → ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧
        let Sk := {v : Fin (k + 1) → ℝ // Finset.univ.sum (fun i => (v i) ^ 2) = 1}
        let Dk := {v : Fin (k + 1) → ℝ // Finset.univ.sum (fun i => (v i) ^ 2) ≤ 1}
        ∀ g : Sk → ↥V, Continuous g →
          ∃ G : Dk → ↥U, Continuous G ∧
            ∀ v : Sk, (G ⟨v.val, le_of_eq v.property⟩).val = (g v).val

/-- Rogers's characterization problem for the Hilbert cube among homogeneous contractible
continua [pearl-2003-topology-proceedings-problems, Contributed Problems I8, p. 38;
Type A (ZFC)]. Is every nondegenerate homogeneous contractible metric continuum homeomorphic to
the Hilbert cube `[0, 1]^ℕ`? -/
def PearlI08HomogeneousContractibleIsHilbertCube : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsHomogeneousSpace X →
    (∃ (x₀ : X) (H : X × unitInterval → X),
      Continuous H ∧ (∀ x, H (x, 0) = x) ∧ ∀ x, H (x, 1) = x₀) →
    Nonempty (X ≃ₜ (ℕ → unitInterval))

/-- Lewis's problem on effective actions of zero-dimensional compact groups on the pseudo-arc
[pearl-2003-topology-proceedings-problems, Contributed Problems J2, p. 38; Type A (ZFC)]. Does
every zero-dimensional compact Hausdorff topological group act continuously and faithfully on
the pseudo-arc? -/
def PearlJ02ZeroDimCompactGroupActsOnPseudoArc : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G → ZeroDimensionalSpace G →
    ∃ act : G → PseudoArcConstruction.Space → PseudoArcConstruction.Space,
      Continuous (fun p : G × PseudoArcConstruction.Space => act p.1 p.2) ∧
      (∀ x, act 1 x = x) ∧ (∀ g h x, act (g * h) x = act g (act h x)) ∧
      ∀ g : G, (∀ x, act g x = x) → g = 1

/-- Lewis's problem on lifting compact group actions from chainable continua to the pseudo-arc
[pearl-2003-topology-proceedings-problems, Contributed Problems J3, p. 38; Type A (ZFC)]. If a
compact Hausdorff topological group acts continuously and faithfully on a chainable metric
continuum, must it act continuously and faithfully on the pseudo-arc? -/
def PearlJ03CompactGroupChainableActsOnPseudoArc : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → CompactSpace G → T2Space G →
    (∃ (X : Type) (_ : MetricSpace X) (act : G → X → X),
      IsChainableContinuum X ∧ Continuous (fun p : G × X => act p.1 p.2) ∧
      (∀ x, act 1 x = x) ∧ (∀ g h x, act (g * h) x = act g (act h x)) ∧
      ∀ g : G, (∀ x, act g x = x) → g = 1) →
    ∃ act : G → PseudoArcConstruction.Space → PseudoArcConstruction.Space,
      Continuous (fun p : G × PseudoArcConstruction.Space => act p.1 p.2) ∧
      (∀ x, act 1 x = x) ∧ (∀ g h x, act (g * h) x = act g (act h x)) ∧
      ∀ g : G, (∀ x, act g x = x) → g = 1

/-- Balogh–Mashburn–Nyikos problem on countable closed migrant covers of subparacompact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems J5, p. 38; Type A (ZFC)]. If a
finite group acts freely by autohomeomorphisms on a regular `T₁` subparacompact space `X`, must
`X` admit a countable closed migrant cover? -/
def PearlJ05SubparacompactFreeFiniteActionMigrant : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [Finite G] (act : G → X ≃ₜ X),
    RegularSpace X → T1Space X → IsSubparacompact X →
    (∀ x, act 1 x = x) → (∀ g h x, act (g * h) x = act g (act h x)) →
    (∀ g : G, g ≠ 1 → ∀ x : X, act g x ≠ x) →
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ ∀ g : G, g ≠ 1 → Disjoint (act g '' F n) (F n)) ∧
      ⋃ n, F n = univ

/-- Balogh–Mashburn–Nyikos problem on finite closed migrant covers for finite `Ind`
[pearl-2003-topology-proceedings-problems, Contributed Problems J6, p. 38; Type A (ZFC)]. If a
finite group acts freely by autohomeomorphisms on a paracompact Hausdorff space of finite large
inductive dimension `Ind(X) ≤ d`, must `X` admit a finite closed migrant cover? -/
def PearlJ06ParacompactFiniteIndFreeActionMigrant : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [Finite G] (act : G → X ≃ₜ X) (d : ℕ),
    ParacompactSpace X → T2Space X → LargeInductiveDimLe d X →
    (∀ x, act 1 x = x) → (∀ g h x, act (g * h) x = act g (act h x)) →
    (∀ g : G, g ≠ 1 → ∀ x : X, act g x ≠ x) →
    ∃ (m : ℕ) (F : Fin m → Set X),
      (∀ i, IsClosed (F i) ∧ ∀ g : G, g ≠ 1 → Disjoint (act g '' F i) (F i)) ∧
      ⋃ i, F i = univ

/-- Guthrie–Stone–Wage problem on semiregular Hausdorff maximally connected spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems K1, p. 38; Type A (ZFC)]. Does
there exist an infinite semiregular Hausdorff maximally connected space? -/
def PearlK01SemiregularHausdorffMaximalConnected : Prop :=
  ∃ (X : Type) (t : TopologicalSpace X),
    Infinite X ∧ @T2Space X t ∧ @SemiregularSpace X t ∧ @ConnectedSpace X t ∧
    ∀ t' : TopologicalSpace X, t' ≤ t → @ConnectedSpace X t' → t' = t

/-- Guthrie–Stone–Wage problem on countable maximally connected Hausdorff spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems K2, p. 38; Type A (ZFC)]. Does
there exist a countably infinite maximally connected Hausdorff space? -/
def PearlK02CountableMaximalConnectedHausdorff : Prop :=
  ∃ (X : Type) (t : TopologicalSpace X),
    Infinite X ∧ Countable X ∧ @T2Space X t ∧ @ConnectedSpace X t ∧
    ∀ t' : TopologicalSpace X, t' ≤ t → @ConnectedSpace X t' → t' = t

/-- Nyikos's problem on weakly `σ`-discrete connected normal spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems K3, p. 38; Type A (ZFC)]. Does
there exist a nondegenerate normal `T₁` connected space that is weakly `σ`-discrete? -/
def PearlK03WeaklySigmaDiscreteConnectedNormal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (D : ℕ → Set X),
    Nontrivial X ∧ NormalSpace X ∧ T1Space X ∧ ConnectedSpace X ∧
    (∀ n, IsDiscrete (D n)) ∧ (∀ n, IsClosed (⋃ i < n, D i)) ∧ ⋃ n, D n = univ

/-- Collins's problem on compact connected locally connected exhaustions
[pearl-2003-topology-proceedings-problems, Contributed Problems K5, p. 39; Type A (ZFC)]. Is
every locally compact, `σ`-compact, connected, locally connected Hausdorff space the union of a
sequence of compact, connected, locally connected subsets `C n ⊆ interior (C (n + 1))`? -/
def PearlK05LocallyCompactSigmaCompactConnectedExh : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → LocallyCompactSpace X → SigmaCompactSpace X →
    ConnectedSpace X → LocallyConnectedSpace X →
    ∃ C : ℕ → Set X,
      (∀ n, IsCompact (C n) ∧ IsConnected (C n) ∧ LocallyConnectedSpace ↥(C n)) ∧
      (∀ n, C n ⊆ interior (C (n + 1))) ∧ ⋃ n, C n = univ

/-- M. E. Rudin's `MA + ¬CH` problem on locally connected perfectly normal compacta
[pearl-2003-topology-proceedings-problems, Contributed Problems K6, p. 39;
Type B (Conditional)]. Does `MA + ¬CH` imply that every compact, perfectly normal, locally
connected Hausdorff space is metrizable? -/
def PearlK06MaNotChPerfectlyNormalLcCompactMetric : Prop :=
  MartinsAxiom ∧ (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) →
    ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X → T2Space X → PerfectlyNormalSpace X → LocallyConnectedSpace X →
      MetrizableSpace X

/-! ## Section 7: Topological Algebra, Retracts & Extensions (Contributed Problems L & O) -/

/-- Grant's power problem for minimal topological groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L2, p. 39; Type A (ZFC)]. If
every finite power of a Hausdorff topological group `G` is minimal, must every arbitrary power
`G^ι` be minimal? -/
def PearlL02AllFinitePowersMinimalImpliesAnyPower : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    (∀ n : ℕ, IsMinimalGroup (Fin n → G)) →
    ∀ ι : Type, IsMinimalGroup (ι → G)

/-- McCoy's problem on compact-open function spaces that are `k`-spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems L3, p. 39; Type A (ZFC)]. If
`X` is a Tychonoff `k`-space and `C(X, ℝ)` with the compact-open topology is a `k`-space, must
`X` be hemicompact? -/
def PearlL03CompactOpenKSpaceImpliesHemicompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T35Space X → IsKSpace X → IsKSpace C(X, ℝ) →
    ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧
      ∀ L : Set X, IsCompact L → ∃ n, L ⊆ K n

/-- van Douwen's problem on non-groupable compact zero-dimensional topological quasigroups
[pearl-2003-topology-proceedings-problems, Contributed Problems L5(1), p. 39; Type A (ZFC)].
Does there exist a compact zero-dimensional Hausdorff topological quasigroup whose underlying
topological space admits no topological group structure? -/
def PearlL05CompactZeroDimQuasigroupNotGroupable : Prop :=
  ∃ (G : Type) (_ : TopologicalSpace G) (mul ldiv rdiv : G → G → G),
    CompactSpace G ∧ T2Space G ∧ ZeroDimensionalSpace G ∧
    Continuous (fun p : G × G => mul p.1 p.2) ∧
    Continuous (fun p : G × G => ldiv p.1 p.2) ∧
    Continuous (fun p : G × G => rdiv p.1 p.2) ∧
    (∀ a b, mul (rdiv a b) b = a ∧ ∀ x, mul x b = a → x = rdiv a b) ∧
    (∀ a b, mul b (ldiv b a) = a ∧ ∀ x, mul b x = a → x = ldiv b a) ∧
    ¬ ∃ _ : Group G, IsTopologicalGroup G

/-- van Douwen's problem on compact quasigroups with jointly continuous multiplication and only
separately continuous divisions [pearl-2003-topology-proceedings-problems, Contributed Problems
L5(2), p. 39; Type A (ZFC)]. Does there exist a compact Hausdorff quasigroup whose
multiplication is jointly continuous while its division operations are separately continuous
but not both jointly continuous? -/
def PearlL05CompactQuasigroupJointMulSeparateDiv : Prop :=
  ∃ (G : Type) (_ : TopologicalSpace G) (mul ldiv rdiv : G → G → G),
    CompactSpace G ∧ T2Space G ∧
    Continuous (fun p : G × G => mul p.1 p.2) ∧
    (∀ a, Continuous (fun b => ldiv a b) ∧ Continuous (fun b => ldiv b a)) ∧
    (∀ a, Continuous (fun b => rdiv a b) ∧ Continuous (fun b => rdiv b a)) ∧
    (∀ a b, mul (rdiv a b) b = a ∧ ∀ x, mul x b = a → x = rdiv a b) ∧
    (∀ a b, mul b (ldiv b a) = a ∧ ∀ x, mul b x = a → x = ldiv b a) ∧
    ¬ (Continuous (fun p : G × G => ldiv p.1 p.2) ∧
       Continuous (fun p : G × G => rdiv p.1 p.2))

/-- van Douwen's problem on coproduct topologies on weak products of abelian topological groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L6, p. 40; Type A (ZFC)]. Can
two families of abelian topological groups sharing the same underlying spaces and identities
induce different coproduct topologies on their weak product? -/
def PearlL06CoproductTopologyWeakProductDependsOp : Prop :=
  ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)) (e : ∀ i, X i)
    (g₁ g₂ : ∀ i, CommGroup (X i)),
    (∀ i, @IsTopologicalGroup (X i) _ (g₁ i).toGroup ∧
          @IsTopologicalGroup (X i) _ (g₂ i).toGroup ∧
          (g₁ i).one = e i ∧ (g₂ i).one = e i) ∧
    let W := {f : ∀ i, X i // {i : I | f i ≠ e i}.Finite}
    let IsFinEmb (F : Finset I) (emb : (∀ i : F, X i.val) → W) : Prop :=
      (∀ p (i : F), (emb p).val i.val = p i) ∧ ∀ p (i : I), i ∉ F → (emb p).val i = e i
    ∃ (G₁ G₂ : CommGroup W) (t₁ t₂ : TopologicalSpace W),
      (∀ x y i, (G₁.mul x y).val i = (g₁ i).mul (x.val i) (y.val i)) ∧
      (∀ x y i, (G₂.mul x y).val i = (g₂ i).mul (x.val i) (y.val i)) ∧
      @IsTopologicalGroup W t₁ G₁.toGroup ∧
      (∀ F emb, IsFinEmb F emb → @Continuous _ W _ t₁ emb) ∧
      (∀ t' : TopologicalSpace W, @IsTopologicalGroup W t' G₁.toGroup →
        (∀ F emb, IsFinEmb F emb → @Continuous _ W _ t' emb) → t₁ ≤ t') ∧
      @IsTopologicalGroup W t₂ G₂.toGroup ∧
      (∀ F emb, IsFinEmb F emb → @Continuous _ W _ t₂ emb) ∧
      (∀ t' : TopologicalSpace W, @IsTopologicalGroup W t' G₂.toGroup →
        (∀ F emb, IsFinEmb F emb → @Continuous _ W _ t' emb) → t₂ ≤ t') ∧
      t₁ ≠ t₂

/-- Arhangel'skii's dimension problem for free topological groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L7, p. 40; Type A (ZFC)]. If
`G` is the free Markov topological group on a Tychonoff space `X` and `dim(βG) = 0`, must
`dim(G) = 0` hold? -/
def PearlL07FreeGroupStoneCechDimZeroImpliesDimZero : Prop :=
  ∀ (X G : Type) [TopologicalSpace X] [Group G] [TopologicalSpace G] (ι : X → G),
    T35Space X → IsFreeTopologicalGroupOn X G ι →
    CozeroCoveringDimLe 0 G → CoveringDimLe 0 G

/-- Shakhmatov's tightness problem for squares of countably compact groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L8, p. 40; Type A (ZFC)]. Does
every countably compact Hausdorff topological group satisfy `t(G × G) = t(G)`? -/
def PearlL08CountablyCompactGroupTightnessSquare : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G →
    topTightness (G × G) = topTightness G

/-- Shakhmatov's Fréchet–Urysohn square problem for countably compact groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L9, p. 40; Type A (ZFC)]. If
`G` is a countably compact Fréchet–Urysohn Hausdorff topological group, must `G × G` be
Fréchet–Urysohn? -/
def PearlL09CountablyCompactFrechetGroupSquare : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → FrechetUrysohnSpace G →
    FrechetUrysohnSpace (G × G)

/-- Shakhmatov's countable power problem for Fréchet–Urysohn topological groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L10, p. 40; Type A (ZFC)]. If
every finite power `G^n` of a Hausdorff topological group `G` is Fréchet–Urysohn, must `G^ℕ` be
Fréchet–Urysohn? -/
def PearlL10AllFinitePowersFrechetGroupOmegaPower : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → (∀ n : ℕ, FrechetUrysohnSpace (Fin n → G)) →
    FrechetUrysohnSpace (ℕ → G)

/-- Shakhmatov's problem on countably compact sequential topological groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L11, p. 40; Type A (ZFC)]. Is
every countably compact sequential Hausdorff topological group Fréchet–Urysohn? -/
def PearlL11CountablyCompactSequentialGroupFrechet : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → CountablyCompactSpace G → SequentialSpace G →
    FrechetUrysohnSpace G

/-- Shakhmatov's ZFC problem on Fréchet–Urysohn topological groups failing `α₃`
[pearl-2003-topology-proceedings-problems, Contributed Problems L15, p. 41; Type A (ZFC)]. Does
there exist in ZFC a Fréchet–Urysohn Hausdorff topological group that is not an `α₃`-space? -/
def PearlL15FrechetGroupNotAlphaThreeZfc : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
    IsTopologicalGroup G ∧ T2Space G ∧ FrechetUrysohnSpace G ∧
    ¬ ∀ (x : G) (s : ℕ → ℕ → G), (∀ k, Tendsto (s k) atTop (𝓝 x)) →
      ∃ t : ℕ → G, Tendsto t atTop (𝓝 x) ∧
        {k : ℕ | (range t ∩ range (s k)).Infinite}.Infinite

/-- Tkachenko's problem on `ℝ`-factorizability of the free abelian group over the Sorgenfrey
line [pearl-2003-topology-proceedings-problems, Contributed Problems L21, p. 41;
Type A (ZFC)]. Is the free abelian Markov topological group over the Sorgenfrey line
`ℝ`-factorizable? -/
def PearlL21FreeAbelianGroupSorgenfreyRFactorizable : Prop :=
  ∀ (G : Type) [CommGroup G] [TopologicalSpace G] (ι : SorgenfreyLine → G),
    IsFreeAbelianTopologicalGroupOn SorgenfreyLine G ι → IsRFactorizableGroup G

/-- Tkachenko's factorization conjecture for `ω`-narrow topological groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L22, p. 41; Type A (ZFC)]. Does
every continuous real-valued function on an `ω`-narrow Hausdorff topological group factor
through a continuous homomorphism onto a Hausdorff topological group of weight at most `𝔠`? -/
def PearlL22OmegaNarrowGroupFactorsWeightContinuum : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] (f : G → ℝ),
    IsOmegaNarrowGroup G → T2Space G → Continuous f →
    ∃ (H : Type) (_ : Group H) (_ : TopologicalSpace H) (π : G →* H) (h : H → ℝ),
      IsTopologicalGroup H ∧ T2Space H ∧ topWeight H ≤ (𝔠 : Cardinal.{0}) ∧
      Continuous π ∧ Surjective π ∧ Continuous h ∧ ∀ x : G, f x = h (π x)

/-- Tkachenko's problem on `ℝ`-factorizability of subgroups of powers of `ℤ`
[pearl-2003-topology-proceedings-problems, Contributed Problems L23, p. 41; Type A (ZFC)]. Is
every subgroup of a product `ℤ^τ` (with the product of discrete topologies)
`ℝ`-factorizable? -/
def PearlL23SubgroupOfIntPowerRFactorizable : Prop :=
  ∀ (ι G : Type) [Group G] [TopologicalSpace G] (e : G → (ι → ℤ)),
    IsTopologicalGroup G → IsEmbedding e → (∀ x y i, e (x * y) i = e x i + e y i) →
    IsRFactorizableGroup G

/-- Tkachenko's problem on weak Lindelöfness of `ℝ`-factorizable groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L24, p. 41; Type A (ZFC)]. Is
every `ℝ`-factorizable Hausdorff topological group weakly Lindelöf? -/
def PearlL24RFactorizableGroupIsWeaklyLindelof : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G],
    IsTopologicalGroup G → T2Space G → IsRFactorizableGroup G → IsWeaklyLindelof G

/-- Tkachenko's problem on products of countably tight `ℝ`-factorizable groups with compact
groups [pearl-2003-topology-proceedings-problems, Contributed Problems L29, p. 42;
Type A (ZFC)]. If `G` is a countably tight `ℝ`-factorizable Hausdorff group and `K` is a
compact Hausdorff group, must `G × K` be `ℝ`-factorizable? -/
def PearlL29CountablyTightRFactTimesCompactRFact : Prop :=
  ∀ (G K : Type) [Group G] [Group K] [TopologicalSpace G] [TopologicalSpace K],
    IsTopologicalGroup G → T2Space G → CountablyTightSpace G → IsRFactorizableGroup G →
    IsTopologicalGroup K → T2Space K → CompactSpace K → IsRFactorizableGroup (G × K)

/-- Tkachenko's problem on products of Lindelöf groups with precompact groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L30, p. 42; Type A (ZFC)]. Must
the product of a Lindelöf Hausdorff topological group with a precompact Hausdorff topological
group be `ℝ`-factorizable? -/
def PearlL30LindelofTimesPrecompactGroupRFact : Prop :=
  ∀ (G H : Type) [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H],
    IsTopologicalGroup G → T2Space G → LindelofSpace G →
    IsPrecompactGroup H → T2Space H → IsRFactorizableGroup (G × H)

/-- Tkachenko's problem on closures of `G_{δ,Σ}` subsets in `k`-groups
[pearl-2003-topology-proceedings-problems, Contributed Problems L31, p. 42; Type A (ZFC)]. In a
Hausdorff topological group `H` that is a `k`-space, must the closure of every union of `G_δ`
subsets be a `G_δ` subset? -/
def PearlL31ClosureOfGDeltaSigmaInKGroupIsGDelta : Prop :=
  ∀ (H : Type) [Group H] [TopologicalSpace H] (A : Set H),
    IsTopologicalGroup H → T2Space H → IsKSpace H →
    (∀ x ∈ A, ∃ G : Set H, IsGδ G ∧ x ∈ G ∧ G ⊆ A) → IsGδ (closure A)

/-- Teng's normality problem for `C_p(Y | X)` of a Fortissimo space
[pearl-2003-topology-proceedings-problems, Contributed Problems L41, p. 43; Type A (ZFC)]. For
an uncountable Fortissimo space `X = I ∪ {∞}` with unique nonisolated point `∞` and `Y = I`, is
the restriction space `C_p(Y | X)` normal? -/
def PearlL41FortissimoRestrictionCpNormal : Prop :=
  ∀ I : Type, ¬ Countable I →
    NormalSpace {f : I → ℝ // ∃ c : ℝ, {i : I | f i ≠ c}.Countable}

/-- Teng's homeomorphism problem for `C_p(Y | X)` of a Fortissimo space
[pearl-2003-topology-proceedings-problems, Contributed Problems L42, p. 43; Type A (ZFC)]. For
an uncountable Fortissimo space `X = I ∪ {∞}`, is `C_p(I | X)` homeomorphic to the `Σ`-product
of `X` copies of `ℝ`? -/
def PearlL42FortissimoRestrictionCpHomeoSigmaProd : Prop :=
  ∀ I : Type, ¬ Countable I →
    Nonempty ({f : I → ℝ // ∃ c : ℝ, {i : I | f i ≠ c}.Countable} ≃ₜ
      {f : Option I → ℝ // {x : Option I | f x ≠ 0}.Countable})

/-- Wong's problem on pointedness of points in compact metrizable absolute retracts
[pearl-2003-topology-proceedings-problems, Contributed Problems O1, p. 45; Type A (ZFC)]. Is
every point `p` of a compact metrizable absolute retract `M` pointed (admitting a strong
deformation retraction `H` onto `{p}` with `H (x, t) = p ↔ x = p` for all `t < 1`)? -/
def PearlO01EveryPointCompactArIsPointed : Prop :=
  ∀ (M : Type) [TopologicalSpace M] (p : M),
    CompactSpace M → MetrizableSpace M →
    (∀ (Y : Type) [TopologicalSpace Y] (e : M → Y),
      MetrizableSpace Y → IsClosedEmbedding e →
      ∃ r : Y → M, Continuous r ∧ ∀ x : M, r (e x) = x) →
    ∃ H : M × unitInterval → M, Continuous H ∧
      (∀ x, H (x, 0) = x) ∧ (∀ x, H (x, 1) = p) ∧ (∀ t, H (p, t) = p) ∧
      ∀ (x : M) (t : unitInterval), t < 1 → H (x, t) = p → x = p

/-- Sennott's `γ`-ZIP product `C`-embedding problem
[pearl-2003-topology-proceedings-problems, Contributed Problems O8, p. 45; Type A (ZFC)]. If
`S` is a closed subset of a normal `T₁` space `X` such that `(X, S)` has the `#S`-zero-set
interpolation property, must `S × Y` be `C`-embedded in `X × Y` for every metric space `Y` of
weight at most `#S`? -/
def PearlO08GammaZipClosedSubspaceProductCEmbedded : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (S : Set X),
    NormalSpace X → T1Space X → IsClosed S →
    (∀ d : X → X → ℝ, (∀ x, d x x = 0) → (∀ x y, 0 ≤ d x y) → (∀ x y, d x y = d y x) →
      (∀ x y z, d x z ≤ d x y + d y z) → Continuous (fun p : X × X => d p.1 p.2) →
      (∃ D : Set X, #D ≤ #S ∧ ∀ x : X, ∀ ε : ℝ, 0 < ε → ∃ y ∈ D, d x y < ε) →
      ∃ Z : Set X, IsZeroSet Z ∧ S ⊆ Z ∧ ∀ x ∈ Z, ∃ s ∈ S, d x s = 0) →
    ∀ (Y : Type) [TopologicalSpace Y], MetrizableSpace Y → topWeight Y ≤ #S →
      IsCEmbedded (S ×ˢ (univ : Set Y))

/-- Sennott's question on `C`-embedding products with the rationals `ℚ`
[pearl-2003-topology-proceedings-problems, Contributed Problems O9, p. 46; Type A (ZFC)]. If `S`
is `C`-embedded in a Tychonoff space `X`, must `S × ℚ` be `C`-embedded in `X × ℚ`? -/
def PearlO09CEmbeddedProductRationalsIsCEmbedded : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (S : Set X),
    T35Space X → IsCEmbedded S → IsCEmbedded (S ×ˢ (univ : Set ℚ))

/-- Koyama's problem on refinable maps preserving extendability with respect to compact ANRs
[pearl-2003-topology-proceedings-problems, Contributed Problems O10, p. 46; Type A (ZFC)]. If
`r : X → Y` is a refinable map between compact metric spaces and `Y` is extendable with respect
to a compact metric ANR `K`, must `X` also be extendable with respect to `K`? -/
def PearlO10RefinableMapPreservesAnrExtendability : Prop :=
  let IsCompactAnr (K : Type) [TopologicalSpace K] : Prop :=
    CompactSpace K ∧ MetrizableSpace K ∧
    ∀ (Z : Type) [TopologicalSpace Z] (e : K → Z),
      MetrizableSpace Z → IsClosedEmbedding e →
      ∃ (U : Set Z) (ρ : ↥U → K) (hsub : range e ⊆ U), IsOpen U ∧ Continuous ρ ∧
        ∀ x : K, ρ ⟨e x, hsub (mem_range_self x)⟩ = x
  ∀ (X Y K : Type) [MetricSpace X] [MetricSpace Y] [TopologicalSpace K] (r : X → Y),
    CompactSpace X → CompactSpace Y → IsCompactAnr K → Continuous r → Surjective r →
    (∀ ε : ℝ, 0 < ε → ∃ g : X → Y, Continuous g ∧ Surjective g ∧
      (∀ x : X, dist (r x) (g x) < ε) ∧
      ∀ y : Y, ∀ x₁ x₂ : X, g x₁ = y → g x₂ = y → dist x₁ x₂ < ε) →
    (∀ (F : Set Y) (f : ↥F → K), IsClosed F → Continuous f →
      ∃ g : Y → K, Continuous g ∧ ∀ x : ↥F, g x.val = f x) →
    ∀ (F : Set X) (f : ↥F → K), IsClosed F → Continuous f →
      ∃ g : X → K, Continuous g ∧ ∀ x : ↥F, g x.val = f x

/-- Levy's ZFC problem on `2`-embedded subsets of metric spaces that are not `ω`-embedded
[pearl-2003-topology-proceedings-problems, Contributed Problems O13, p. 46; Type A (ZFC)]. Does
there exist in ZFC a metrizable space with a `2`-embedded subset that is not `ω`-embedded? -/
def PearlO13MetricSpaceTwoEmbeddedNotOmegaEmbedZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (S : Set X),
    MetrizableSpace X ∧
    (∀ f : ↥S → Bool, Continuous f → ∃ g : X → Bool, Continuous g ∧ ∀ x : ↥S, g x.val = f x) ∧
    ¬ ∀ f : ↥S → ℕ, Continuous f → ∃ g : X → ℕ, Continuous g ∧ ∀ x : ↥S, g x.val = f x

/-! ## Section 8: Products, Hyperspaces, Remainders, Dimension, Set Theory & Games (P–Y) -/

/-- Williams's ZFC problem on coabsoluteness of `ℕ*` and `ℝ*`
[pearl-2003-topology-proceedings-problems, Contributed Problems P1, p. 46; Type A (ZFC)]. Are
`βℕ \ ℕ` and `βℝ \ ℝ` coabsolute in ZFC? -/
def PearlP01BetaNatAndBetaRealRemaindersCoabsolute : Prop :=
  AreCoabsolute BetaNatRemainder {p : StoneCech ℝ // p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ)}

/-- Williams's ZFC problem on coabsoluteness of `ℕ*` and `ℕ* × ℕ*`
[pearl-2003-topology-proceedings-problems, Contributed Problems P2, p. 46; Type A (ZFC)]. Are
`βℕ \ ℕ` and `(βℕ \ ℕ) × (βℕ \ ℕ)` coabsolute in ZFC? -/
def PearlP02BetaNatRemainderCoabsoluteWithSquare : Prop :=
  AreCoabsolute BetaNatRemainder (BetaNatRemainder × BetaNatRemainder)

/-- Williams's problem on coabsoluteness of `ℝ*` and `ℝ* × ℝ*`
[pearl-2003-topology-proceedings-problems, Contributed Problems P3, p. 46; Type A (ZFC)]. Are
`βℝ \ ℝ` and `(βℝ \ ℝ) × (βℝ \ ℝ)` coabsolute? -/
def PearlP03BetaRealRemainderCoabsoluteWithSquare : Prop :=
  let RStar := {p : StoneCech ℝ // p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ)}
  AreCoabsolute RStar (RStar × RStar)

/-- M. E. Rudin's problem on perfect images of normal subspaces of `Σ`-products of real lines
[pearl-2003-topology-proceedings-problems, Contributed Problems P7, p. 47; Type A (ZFC)]. Can
every perfect continuous Hausdorff image of a normal subspace of a `Σ`-product of real lines be
embedded into some `Σ`-product of real lines? -/
def PearlP07PerfectImageNormalSigmaSubspaceEmbeds : Prop :=
  ∀ (ι : Type) (S : Set {f : ι → ℝ // {i : ι | f i ≠ 0}.Countable})
    (Y : Type) [TopologicalSpace Y] (p : ↥S → Y),
    NormalSpace ↥S → T2Space Y → IsPerfectMap p →
    ∃ (κ : Type) (e : Y → {f : κ → ℝ // {i : κ | f i ≠ 0}.Countable}), IsEmbedding e

/-- Przymusiński's problem on embedding spaces with a point-countable base into `Σ`-products
[pearl-2003-topology-proceedings-problems, Contributed Problems P8, p. 47; Type A (ZFC)]. Can
every Tychonoff space with a point-countable base be embedded into a `Σ`-product of unit
intervals? -/
def PearlP08TychonoffPcbEmbedsSigmaProductIntervals : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X → HasPointCountableBase X →
    ∃ (κ : Type) (e : X → {f : κ → unitInterval // {i : κ | f i ≠ 0}.Countable}),
      IsEmbedding e

/-- Saks's problem on `2^𝔠` ultrafilters with pairwise disjoint limit sets in `ℕ*`
[pearl-2003-topology-proceedings-problems, Contributed Problems P10, p. 47; Type A (ZFC)]. Does
there exist `D ⊆ ℕ*` of cardinality `2^𝔠` such that distinct `d, d' ∈ D` never share a common
limit in `ℕ*` of sequences in `βℕ`? -/
def PearlP10TwoPowCUltrafiltersDisjointLimitSets : Prop :=
  ∃ D : Set BetaNatRemainder, #D = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ∧
    ∀ d ∈ D, ∀ d' ∈ D, d ≠ d' →
      ∀ (s t : ℕ → Ultrafilter ℕ) (x y : BetaNatRemainder),
        Tendsto s (d.val : Filter ℕ) (𝓝 x.val) → Tendsto t (d'.val : Filter ℕ) (𝓝 y.val) → x ≠ y

/-- Saks's problem on `2^𝔠` weak P-points with countably isolated RK-image closure hulls
[pearl-2003-topology-proceedings-problems, Contributed Problems P11, p. 47; Type A (ZFC)]. Does
there exist a `2^𝔠`-sized family `D` of weak P-points in `ℕ*` such that every limit point of a
countable union from `⋃_{d ∈ D} F(d)` is separated from the complement of some countable
subfamily `C ⊆ D`? -/
def PearlP11WeakPPointsCountableClosureIsolation : Prop :=
  let F (d : BetaNatRemainder) : Set BetaNatRemainder :=
    {u : BetaNatRemainder | ∃ f : ℕ → ℕ, d.val.map f = u.val}
  ∃ D : Set BetaNatRemainder, #D = (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) ∧
    (∀ d ∈ D, IsWeakPPoint d) ∧
    ∀ (A : Set BetaNatRemainder) (x : BetaNatRemainder),
      A.Countable → A ⊆ ⋃ d ∈ D, F d → x ∈ closure A →
      ∃ C ⊆ D, C.Countable ∧ ∀ B : Set BetaNatRemainder,
        B.Countable → B ⊆ ⋃ d ∈ D \ C, F d → x ∉ closure B

/-- Pol's descriptive-set-theoretic problem on countable-dimensional compacta in the Hilbert
cube [pearl-2003-topology-proceedings-problems, Contributed Problems P14, p. 48; Type A (ZFC)].
In the Vietoris hyperspace of nonempty compact subsets of the Hilbert cube `Q`, is the family
of countable-dimensional compacta not co-analytic? -/
def PearlP14CountableDimSubsetsHilbertCubeNotCoanal : Prop :=
  let H := VietorisHyperspace (ℕ → unitInterval)
  let A : Set H := {K : H | IsCountableDimensional ↥K.val}
  ¬ ∃ f : (ℕ → ℕ) → H, Continuous f ∧ range f = Aᶜ

/-- van Douwen's problem on preservation of paracompactness of `□^ω X` under compact images
[pearl-2003-topology-proceedings-problems, Contributed Problems P17, p. 48; Type A (ZFC)]. If
`Y` is a Hausdorff continuous image of a compact Hausdorff space `X` and `□^ω X` is
paracompact, must `□^ω Y` be paracompact? -/
def PearlP17BoxPowerParacompactPreservedByImage : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    CompactSpace X → T2Space X → T2Space Y → Continuous f → Surjective f →
    @ParacompactSpace (ℕ → X) (boxTopology (fun _ : ℕ => X)) →
    @ParacompactSpace (ℕ → Y) (boxTopology (fun _ : ℕ => Y))

/-- van Douwen's problem on preservation of paracompactness of `G_δ`-modifications of compacta
[pearl-2003-topology-proceedings-problems, Contributed Problems P17, p. 48; Type A (ZFC)]. If
`Y` is a Hausdorff continuous image of a compact Hausdorff space `X` and the `G_δ`-modification
of `X` is paracompact, must the `G_δ`-modification of `Y` be paracompact? -/
def PearlP17GDeltaModParacompactPreservedByImage : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    CompactSpace X → T2Space X → T2Space Y → Continuous f → Surjective f →
    @ParacompactSpace X (generateFrom {G : Set X | IsGδ G}) →
    @ParacompactSpace Y (generateFrom {G : Set Y | IsGδ G})

/-- Nyikos's problem on base-point dependence of normality in `Σ`-products
[pearl-2003-topology-proceedings-problems, Contributed Problems P18, p. 48; Type A (ZFC)]. Can a
product `∏_{i ∈ I} X_i` admit two base points `a, b` such that the `Σ`-product around `a` is
normal while the `Σ`-product around `b` is not normal? -/
def PearlP18SigmaProductNormalityDependsBasePoint : Prop :=
  ∃ (I : Type) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)) (a b : ∀ i, X i),
    (∀ i, T35Space (X i)) ∧
    NormalSpace {f : ∀ i, X i // {i : I | f i ≠ a i}.Countable} ∧
    ¬ NormalSpace {f : ∀ i, X i // {i : I | f i ≠ b i}.Countable}

/-- Isiwata's problem on `κ`-metrizability of Stone–Čech compactifications of pseudocompact
`κ`-metric spaces [pearl-2003-topology-proceedings-problems, Contributed Problems P23, p. 49;
Type A (ZFC)]. Does there exist a pseudocompact `κ`-metrizable Tychonoff space `X` whose
Stone–Čech compactification `βX` is not `κ`-metrizable? -/
def PearlP23PseudocompactKappaMetricNonKappaBeta : Prop :=
  let IsKappaMetrizable (Z : Type) [TopologicalSpace Z] : Prop :=
    ∃ ρ : Z → Set Z → ℝ,
      (∀ z C, 0 ≤ ρ z C) ∧
      (∀ C : Set Z, C = closure (interior C) →
        (∀ z, ρ z C = 0 ↔ z ∈ C) ∧ Continuous (fun z => ρ z C)) ∧
      (∀ C₁ C₂ : Set Z, C₁ = closure (interior C₁) → C₂ = closure (interior C₂) →
        C₁ ⊆ C₂ → ∀ z, ρ z C₂ ≤ ρ z C₁) ∧
      ∀ 𝒞 : Set (Set Z), 𝒞.Nonempty → (∀ C ∈ 𝒞, C = closure (interior C)) →
        (∀ A ∈ 𝒞, ∀ B ∈ 𝒞, A ⊆ B ∨ B ⊆ A) →
        ∀ z, ρ z (closure (⋃₀ 𝒞)) = sInf ((fun C => ρ z C) '' 𝒞)
  ∃ (X : Type) (_ : TopologicalSpace X),
    T35Space X ∧ PseudocompactSpace X ∧ IsKappaMetrizable X ∧ ¬ IsKappaMetrizable (StoneCech X)

/-- Ntantu's problem on compact hyperspaces as continuous images of the Baire space
[pearl-2003-topology-proceedings-problems, Contributed Problems P26, p. 49; Type A (ZFC)]. If
the Vietoris hyperspace `K(X)` of nonempty compact subsets of a Tychonoff space `X` is a
continuous image of `ℕ^ℕ`, must `X` be a compact-covering image of `ℕ^ℕ`? -/
def PearlP26HyperspaceCompactImageOfBaireCompCov : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T35Space X →
    (∃ f : (ℕ → ℕ) → {K : VietorisHyperspace X // IsCompact K.val},
      Continuous f ∧ Surjective f) →
    ∃ g : (ℕ → ℕ) → X, IsCompactCoveringMap g

/-- Lawrence's closed-section problem for `□^ω ℚ` over `∇^ω ℚ`
[pearl-2003-topology-proceedings-problems, Contributed Problems P29, p. 49; Type A (ZFC)]. Does
`□^ω ℚ` contain a closed subset `C` meeting each `∇^ω ℚ`-fiber in at most one point whose image
in `∇^ω ℚ` is dense? -/
def PearlP29BoxRationalsClosedSectionDenseInNabla : Prop :=
  let tBox := boxTopology (fun _ : ℕ => ℚ)
  ∃ (Y : Type) (_ : TopologicalSpace Y) (q : (ℕ → ℚ) → Y) (C : Set (ℕ → ℚ)),
    @Topology.IsQuotientMap (ℕ → ℚ) Y tBox _ q ∧
    (∀ f g : ℕ → ℚ, q f = q g ↔ {n : ℕ | f n ≠ g n}.Finite) ∧
    @IsClosed (ℕ → ℚ) tBox C ∧ Dense (q '' C) ∧
    ∀ f ∈ C, ∀ g ∈ C, q f = q g → f = g

/-- Lawrence's closed-section problem for `□^ω (ℕ^ℕ)` over `∇^ω (ℕ^ℕ)`
[pearl-2003-topology-proceedings-problems, Contributed Problems P30, p. 49; Type A (ZFC)]. Does
`□^ω (ℕ^ℕ)` contain a closed subset `C` meeting each `∇^ω`-fiber in at most one point whose
image in `∇^ω (ℕ^ℕ)` is dense? -/
def PearlP30BoxIrrationalsClosedSectionDenseNabla : Prop :=
  let P := ℕ → ℕ
  let tBox := boxTopology (fun _ : ℕ => P)
  ∃ (Y : Type) (_ : TopologicalSpace Y) (q : (ℕ → P) → Y) (C : Set (ℕ → P)),
    @Topology.IsQuotientMap (ℕ → P) Y tBox _ q ∧
    (∀ f g : ℕ → P, q f = q g ↔ {n : ℕ | f n ≠ g n}.Finite) ∧
    @IsClosed (ℕ → P) tBox C ∧ Dense (q '' C) ∧
    ∀ f ∈ C, ∀ g ∈ C, q f = q g → f = g

/-- Levy's problem on connectedness of the weak P-points of `β[0, 1) \ [0, 1)`
[pearl-2003-topology-proceedings-problems, Contributed Problems P31, p. 49; Type A (ZFC)]. Is
the set of weak P-points of `β[0, 1) \ [0, 1)` connected? -/
def PearlP31WeakPPointsHalfOpenRemainderConnected : Prop :=
  let H := ↥(Set.Ico (0 : ℝ) 1)
  let Rem := {p : StoneCech H // p ∉ range (stoneCechUnit : H → StoneCech H)}
  IsConnected {p : Rem | IsWeakPPoint p}

/-- Levy's problem on normality of `βX \ {p}` for Lindelöf spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems P32, p. 50; Type A (ZFC)]. Does
there exist a Lindelöf Tychonoff space `X` and a point `p ∈ βX \ X` such that `βX \ {p}` is
normal? -/
def PearlP32LindelofStoneCechMinusPointNormal : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (p : StoneCech X),
    T35Space X ∧ LindelofSpace X ∧
    p ∉ range (stoneCechUnit : X → StoneCech X) ∧
    NormalSpace {q : StoneCech X // q ≠ p}

/-- Okuyama's product problem for paracompact and `K`-analytic spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems P33 (Okuyama), p. 50;
Type A (ZFC)]. If `X` is paracompact Hausdorff, `Y` is `K`-analytic Hausdorff, and `X × Y` is
normal, must `X × Y` be paracompact? -/
def PearlP33ParacompactTimesKAnalyticNormalIsPara : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
    ParacompactSpace X → T2Space X → T2Space Y →
    (∃ φ : (ℕ → ℕ) → Set Y, (∀ α, IsCompact (φ α)) ∧ (⋃ α, φ α) = univ ∧
      ∀ U : Set Y, IsOpen U → IsOpen {α : ℕ → ℕ | φ α ⊆ U}) →
    NormalSpace (X × Y) → ParacompactSpace (X × Y)

/-- LaBerge's countable sum problem for non-Lindelöf ACRIN spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems P33 (LaBerge), p. 50;
Type A (ZFC)]. Does there exist a countable sequence of non-Lindelöf ACRIN spaces whose
topological disjoint union is ACRIN? -/
def PearlP33CountableSumNonLindelofAcrinIsAcrin : Prop :=
  ∃ (A : ℕ → Type) (_ : ∀ n, TopologicalSpace (A n)),
    (∀ n, IsAcrinSpace (A n) ∧ ¬ LindelofSpace (A n)) ∧
    IsAcrinSpace (Σ n : ℕ, A n)

/-- LaBerge's doubling problem for ACRIN spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems P34, p. 50; Type A (ZFC)]. Does
there exist an ACRIN space `X` such that `X ⊕ X` is not ACRIN? -/
def PearlP34AcrinSpaceWithNonAcrinDouble : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsAcrinSpace X ∧ ¬ IsAcrinSpace (X ⊕ X)

/-- LaBerge's product problem for Lindelöf spaces yielding non-Lindelöf ACRIN products
[pearl-2003-topology-proceedings-problems, Contributed Problems P35, p. 50; Type A (ZFC)]. Do
there exist regular `T₁` Lindelöf spaces `X` and `Y` whose product `X × Y` is ACRIN yet not
Lindelöf? -/
def PearlP35ProductOfLindelofAcrinNonLindelof : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    RegularSpace X ∧ T1Space X ∧ LindelofSpace X ∧
    RegularSpace Y ∧ T1Space Y ∧ LindelofSpace Y ∧
    IsAcrinSpace (X × Y) ∧ ¬ LindelofSpace (X × Y)

/-- Good's `MA + ¬CH` question on locally compact Dowker spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems P37, p. 50;
Type B (Conditional)]. Does `MA + ¬CH` imply the existence of a locally compact Dowker
space? -/
def PearlP37MaNotChImpliesLocallyCompactDowker : Prop :=
  MartinsAxiom ∧ (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X), IsDowkerSpace X ∧ LocallyCompactSpace X

/-- Good's `MA + ¬CH` question on countable paracompactness of normal squares
[pearl-2003-topology-proceedings-problems, Contributed Problems P38, p. 50;
Type B (Conditional)]. Does `MA + ¬CH` imply that whenever `X` is a normal countably
paracompact `T₁` space with normal square `X²`, the square `X²` is countably paracompact? -/
def PearlP38MaNotChNormalSquareCountablyParacompact : Prop :=
  MartinsAxiom ∧ (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) →
    ∀ (X : Type) [TopologicalSpace X],
      NormalSpace X → T1Space X → CountablyParacompactSpace X →
      NormalSpace (X × X) → CountablyParacompactSpace (X × X)

/-- Good's question on Dowker spaces whose every finite power is Dowker
[pearl-2003-topology-proceedings-problems, Contributed Problems P39, p. 50; Type A (ZFC)]. Does
there exist a Dowker space `X` such that `X^n` is a Dowker space for every `n ≥ 1`? -/
def PearlP39DowkerSpaceAllFinitePowersDowker : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), ∀ n : ℕ, 1 ≤ n → IsDowkerSpace (Fin n → X)

/-- Good's question on Lindelöf spaces whose square is Dowker
[pearl-2003-topology-proceedings-problems, Contributed Problems P40, p. 50; Type A (ZFC)]. Does
there exist a regular `T₁` Lindelöf space whose square is a Dowker space? -/
def PearlP40LindelofSpaceWithDowkerSquare : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ LindelofSpace X ∧ IsDowkerSpace (X × X)

/-- Bonanzinga's ZFC product problem for star-Lindelöf topological groups
[pearl-2003-topology-proceedings-problems, Contributed Problems P41, p. 50; Type A (ZFC)]. Does
there exist in ZFC a pair of star-Lindelöf Hausdorff topological groups whose product is not
star-Lindelöf? -/
def PearlP41ProductTwoStarLindelofGroupsNotStarLin : Prop :=
  ∃ (G H : Type) (_ : Group G) (_ : Group H) (_ : TopologicalSpace G) (_ : TopologicalSpace H),
    IsTopologicalGroup G ∧ T2Space G ∧ StarLindelofSpace G ∧
    IsTopologicalGroup H ∧ T2Space H ∧ StarLindelofSpace H ∧
    ¬ StarLindelofSpace (G × H)

/-- Mattson's problem on zero-dimensional remainders for nowhere rim-compact spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems P42, p. 50; Type A (ZFC)]. Can a
nowhere rim-compact Tychonoff space admit a Hausdorff compactification with zero-dimensional
remainder? -/
def PearlP42NowhereRimCompactZeroDimRemainderComp : Prop :=
  ∃ (X K : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace K) (e : X → K),
    T35Space X ∧ CompactSpace K ∧ T2Space K ∧ IsEmbedding e ∧ Dense (range e) ∧
    (∀ x : X, ¬ ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)) ∧
    ZeroDimensionalSpace ↥((range e)ᶜ)

/-- W. J. Charatonik's problem on induced near-homeomorphisms between hyperspaces
[pearl-2003-topology-proceedings-problems, Contributed Problems P43, p. 50; Type A (ZFC)]. If
`f : X → Y` is a continuous surjection between metric continua such that `C(f)` is a
near-homeomorphism, must `2^f` be a near-homeomorphism? -/
def PearlP43SubcontinuumNearHomeoImpliesVietoris : Prop :=
  ∀ (X Y : Type) [MetricSpace X] [MetricSpace Y] (f : X → Y),
    IsMetricContinuum X → IsMetricContinuum Y → Continuous f → Surjective f →
    (∀ ε : ℝ, 0 < ε → ∃ h : SubcontinuumHyperspace X ≃ₜ SubcontinuumHyperspace Y,
      ∀ K : SubcontinuumHyperspace X,
        (∀ y ∈ f '' K.val.val, ∃ z ∈ (h K).val.val, dist y z < ε) ∧
        (∀ z ∈ (h K).val.val, ∃ y ∈ f '' K.val.val, dist y z < ε)) →
    ∀ ε : ℝ, 0 < ε → ∃ h : VietorisHyperspace X ≃ₜ VietorisHyperspace Y,
      ∀ K : VietorisHyperspace X,
        (∀ y ∈ f '' K.val, ∃ z ∈ (h K).val, dist y z < ε) ∧
        (∀ z ∈ (h K).val, ∃ y ∈ f '' K.val, dist y z < ε)

/-- W. J. Charatonik's problem on confluence of induced hyperspace maps `2^f` versus `C(f)`
[pearl-2003-topology-proceedings-problems, Contributed Problems P44, p. 50; Type A (ZFC)]. If
`f : X → Y` is a continuous surjection between metric continua such that `2^f` is confluent,
must `C(f)` also be confluent? -/
def PearlP44VietorisConfluentImpliesSubcontinuum : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (f2 : VietorisHyperspace X → VietorisHyperspace Y)
    (fC : SubcontinuumHyperspace X → SubcontinuumHyperspace Y),
    IsMetricContinuum X → IsMetricContinuum Y → Continuous f → Surjective f →
    (∀ K : VietorisHyperspace X, (f2 K).val = f '' K.val) →
    (∀ K : SubcontinuumHyperspace X, (fC K).val.val = f '' K.val.val) →
    IsConfluentMap f2 → IsConfluentMap fC

/-- Castañeda's problem on unicoherence of `F₂(X)` for hereditarily unicoherent continua
[pearl-2003-topology-proceedings-problems, Contributed Problems P46, p. 51; Type A (ZFC)]. Does
there exist a hereditarily unicoherent metric continuum `X` whose second symmetric product
`F₂(X)` is not unicoherent? -/
def PearlP46HereditarilyUnicoherentNonUnicoherentF2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ IsHereditarilyUnicoherent X ∧
    ¬ IsUnicoherent (SymmetricProductSpace X 2)

/-- J. J. Charatonik's problem on unicoherence of `F₂(X)` for hereditarily unicoherent
hereditarily decomposable continua [pearl-2003-topology-proceedings-problems, Contributed
Problems P47, p. 51; Type A (ZFC)]. Does there exist a hereditarily unicoherent, hereditarily
decomposable metric continuum `X` whose second symmetric product `F₂(X)` is not unicoherent? -/
def PearlP47HereditarilyUnicDecompNonUnicF2 : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsMetricContinuum X ∧ IsHereditarilyUnicoherent X ∧ IsHereditarilyDecomposable X ∧
    ¬ IsUnicoherent (SymmetricProductSpace X 2)

/-- Charatonik–Charatonik problem on products of Kelley continua with `[0, 1]`
[pearl-2003-topology-proceedings-problems, Contributed Problems P48, p. 51; Type A (ZFC)]. If a
metric continuum `X` has the property of Kelley, must `X × [0, 1]` be semi-Kelley? -/
def PearlP48KelleyContinuumTimesIntervalSemiKelley : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → HasPropertyOfKelley X → IsSemiKelleyContinuum (X × unitInterval)

/-- Charatonik–Charatonik problem on contractibility of `C(X)` for semi-Kelley continua
[pearl-2003-topology-proceedings-problems, Contributed Problems P49, p. 51; Type A (ZFC)]. If a
metric continuum `X` is semi-Kelley, must its subcontinuum hyperspace `C(X)` be contractible? -/
def PearlP49SemiKelleyContinuumHyperspaceContract : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsSemiKelleyContinuum X →
    ∃ (K₀ : SubcontinuumHyperspace X)
      (H : SubcontinuumHyperspace X × unitInterval → SubcontinuumHyperspace X),
      Continuous H ∧ (∀ K, H (K, 0) = K) ∧ ∀ K, H (K, 1) = K₀

/-- Acosta's problem on fans without the property of Kelley and almost unique hyperspace
[pearl-2003-topology-proceedings-problems, Contributed Problems P50, p. 51; Type A (ZFC)]. Must
every fan without the property of Kelley fail to have almost unique hyperspace `C(X)`? -/
def PearlP50NonKelleyFanNotAlmostUniqueHyperspace : Prop :=
  let IsRamificationPt {Z : Type} [TopologicalSpace Z] (v : Z) : Prop :=
    ∃ e₁ e₂ e₃ : unitInterval → Z,
      IsEmbedding e₁ ∧ IsEmbedding e₂ ∧ IsEmbedding e₃ ∧
      e₁ 0 = v ∧ e₂ 0 = v ∧ e₃ 0 = v ∧
      range e₁ ∩ range e₂ = {v} ∧ range e₁ ∩ range e₃ = {v} ∧ range e₂ ∩ range e₃ = {v}
  ∀ (X : Type) [TopologicalSpace X],
    IsDendroid X → {v : X | IsRamificationPt v}.Subsingleton → ¬ HasPropertyOfKelley X →
    ∀ (n : ℕ) (Y : Fin n → Type) (_ : ∀ i, TopologicalSpace (Y i)),
      (∀ i, IsMetricContinuum (Y i) ∧ ¬ Nonempty (Y i ≃ₜ X) ∧
        Nonempty (SubcontinuumHyperspace (Y i) ≃ₜ SubcontinuumHyperspace X)) →
      ∃ (Z : Type) (_ : TopologicalSpace Z),
        IsMetricContinuum Z ∧ ¬ Nonempty (Z ≃ₜ X) ∧
        (∀ i, ¬ Nonempty (Z ≃ₜ Y i)) ∧
        Nonempty (SubcontinuumHyperspace Z ≃ₜ SubcontinuumHyperspace X)

/-- Acosta's unique-hyperspace problem for indecomposable continua with finite-graph proper
subcontinua [pearl-2003-topology-proceedings-problems, Contributed Problems P51, p. 51;
Type A (ZFC)]. Does every indecomposable metric continuum whose every proper nondegenerate
subcontinuum is a finite graph have unique hyperspace `C(X)`? -/
def PearlP51IndecompFiniteGraphSubcontUniqueHyper : Prop :=
  let IsFiniteGraph (Z : Type) [TopologicalSpace Z] : Prop :=
    IsMetricContinuum Z ∧ ∃ (m : ℕ) (A : Fin m → Set Z),
      (∀ i, Nonempty (↥(A i) ≃ₜ unitInterval)) ∧ (⋃ i, A i) = univ ∧
      ∀ i j, i ≠ j → (A i ∩ A j).Finite
  ∀ (X : Type) [TopologicalSpace X],
    IsMetricContinuum X → IsIndecomposableContinuum X →
    (∀ K : Set X, IsCompact K → IsConnected K → K.Nontrivial → K ≠ univ → IsFiniteGraph ↥K) →
    ∀ (Y : Type) [TopologicalSpace Y], IsMetricContinuum Y →
      Nonempty (SubcontinuumHyperspace X ≃ₜ SubcontinuumHyperspace Y) → Nonempty (X ≃ₜ Y)

/-- Acosta's hyperspace problem for compactifications of `ℝ` with distinct end remainders
[pearl-2003-topology-proceedings-problems, Contributed Problems P52, p. 51; Type A (ZFC)]. Let
`X` be a metric compactification of `ℝ` with connected nondegenerate remainder whose left and
right end remainders `R₁` and `R₂` are distinct. Does there exist a non-homeomorphic metric
continuum `Y` with `C(X) ≃ₜ C(Y)`? -/
def PearlP52CompactRealDistinctEndsNonUniqueHyper : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (e : ℝ → X),
    IsMetricContinuum X → IsEmbedding e ∧ Dense (range e) →
    let Rem : Set X := (range e)ᶜ
    let R1 : Set X := ⋂ n : ℕ, closure (e '' Set.Iio (-(n : ℝ)))
    let R2 : Set X := ⋂ n : ℕ, closure (e '' Set.Ioi (n : ℝ))
    IsConnected Rem → Rem.Nontrivial → R1 ≠ R2 →
    ∃ (Y : Type) (_ : TopologicalSpace Y),
      IsMetricContinuum Y ∧ ¬ Nonempty (Y ≃ₜ X) ∧
      Nonempty (SubcontinuumHyperspace X ≃ₜ SubcontinuumHyperspace Y)

/-- Čech / Price problem on surjective nontrivial Čech closure operators on `ℕ` in ZFC
[pearl-2003-topology-proceedings-problems, Contributed Problems Q1, p. 51; Type A (ZFC)]. Does
there exist in ZFC a surjective map `f : P(ℕ) → P(ℕ)` on the power set of `ℕ` with `f ≠ id`,
`A ⊆ f(A)`, and `f(A ∪ B) = f(A) ∪ f(B)` for all `A, B ⊆ ℕ`? -/
def PearlQ01CechClosureFunctionOnNatZfc : Prop :=
  ∃ f : Set ℕ → Set ℕ,
    (∃ A : Set ℕ, f A ≠ A) ∧ (∀ A : Set ℕ, A ⊆ f A) ∧
    (∀ A B : Set ℕ, f (A ∪ B) = f A ∪ f B) ∧ Surjective f

/-- LaBerge's problem on chains of Hausdorff spaces with exactly two compatible Hausdorff
topologies [pearl-2003-topology-proceedings-problems, Contributed Problems QQ3, p. 52;
Type A (ZFC)]. Can an increasing `κ`-chain of Hausdorff spaces (`κ` regular uncountable) admit
exactly two compatible Hausdorff topologies on its union? -/
def PearlQQ03ChainHausdorffExactlyTwoCompatibleTops : Prop :=
  ∃ (κ : Cardinal.{0}) (X : Type) (S : Set.Iio (Cardinal.ord κ) → Set X)
    (tSub : ∀ α : Set.Iio (Cardinal.ord κ), TopologicalSpace ↥(S α))
    (hS : Monotone S),
    (ℵ₀ : Cardinal.{0}) < κ ∧ (Cardinal.ord κ).cof = κ ∧
    (⋃ α, S α) = univ ∧
    (∀ α, @T2Space ↥(S α) (tSub α)) ∧
    (∀ α β (h : α ≤ β), @IsInducing ↥(S α) ↥(S β) (tSub α) (tSub β)
      (fun x => ⟨x.val, hS h x.property⟩)) ∧
    ∃ t₁ t₂ : TopologicalSpace X, t₁ ≠ t₂ ∧
      let Compat (t : TopologicalSpace X) : Prop :=
        @T2Space X t ∧ ∀ α, @IsInducing ↥(S α) X (tSub α) t Subtype.val
      Compat t₁ ∧ Compat t₂ ∧ ∀ t : TopologicalSpace X, Compat t → t = t₁ ∨ t = t₂

/-- Przymusiński's zero-dimensionality problem for metrizable Q-spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems R1 & S8, pp. 52 & 54;
Type A (ZFC)]. If `X` is a metrizable space in which every subset is an `F_σ` set, must
`dim(X) = 0`? -/
def PearlR01MetricEverySubsetFsigmaDimZero : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    MetrizableSpace X → (∀ A : Set X, IsGδ A) → CoveringDimLe 0 X

/-- Pol's boundedness problem for upper semicontinuous decompositions into countable-dimensional
compacta [pearl-2003-topology-proceedings-problems, Contributed Problems R2, p. 52;
Type A (ZFC)]. If `f : X → Y` is a continuous surjection between compact metric spaces whose
fibers are all countable-dimensional, must `sup_{y ∈ Y} trind(f⁻¹(y)) < ω₁`? -/
def PearlR02UscDecompCompactCountableDimBoundTrind : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    CompactSpace X → MetrizableSpace X → CompactSpace Y → MetrizableSpace Y →
    Continuous f → Surjective f →
    (∀ y : Y, IsCountableDimensional ↥(f ⁻¹' {y})) →
    ∃ α : Ordinal.{0}, α < (Ordinal.omega 1 : Ordinal.{0}) ∧
      ∀ y : Y, TransfiniteSmallIndLe α ↥(f ⁻¹' {y})

/-- van Douwen's asymptotic power-dimension ratio problem (`√2`)
[pearl-2003-topology-proceedings-problems, Contributed Problems R6, p. 52; Type A (ZFC)]. Does
there exist a separable metrizable space `X` such that `lim_{n → ∞} dim(X^n) / n = √2`? -/
def PearlR06SeparableMetricPowerDimRatioSqrtTwo : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    SeparableSpace X ∧ MetrizableSpace X ∧
    ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, 1 ≤ n →
      ∃ d : ℕ, CoveringDimLe d (Fin n → X) ∧ (∀ k < d, ¬ CoveringDimLe k (Fin n → X)) ∧
        |((d : ℝ) ^ 2) / ((n : ℝ) ^ 2) - 2| < ε

/-- Hoshina's product dimension inequality for normal products with a Lašnev factor
[pearl-2003-topology-proceedings-problems, Contributed Problems R7, p. 52; Type A (ZFC)]. If
`X × Y` is normal `T₁`, `Y` is a Lašnev space, `dim(X) ≤ m`, and `dim(Y) ≤ n`, must
`dim(X × Y) ≤ m + n`? -/
def PearlR07NormalProductWithLasnevDimSubadditive : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (m n : ℕ),
    NormalSpace (X × Y) → T1Space (X × Y) → IsLasnevSpace Y →
    CoveringDimLe m X → CoveringDimLe n Y → CoveringDimLe (m + n) (X × Y)

/-- Kimura's problem on normal spaces with `trdim` having no compactification with `trind`
[pearl-2003-topology-proceedings-problems, Contributed Problems R8, p. 52; Type A (ZFC)]. Does
there exist a normal `T₁` space `X` possessing `trdim` such that no Hausdorff compactification
of `X` possesses `trind`? -/
def PearlR08NormalTrdimNoCompactificationWithTrind : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (α : Ordinal.{0}),
    NormalSpace X ∧ T1Space X ∧ TransfiniteCoveringDimLe α X ∧
    ∀ (K : Type) [TopologicalSpace K] (e : X → K),
      CompactSpace K → T2Space K → IsEmbedding e → Dense (range e) →
      ∀ β : Ordinal.{0}, ¬ TransfiniteSmallIndLe β K

/-- Chatyrko's problem on invariance of `trdim` under multiplication by the Cantor set
[pearl-2003-topology-proceedings-problems, Contributed Problems R9, p. 52; Type A (ZFC)]. For
every normal `T₁` space `X` and ordinal `α`, does `trdim(X) ≤ α` hold if and only if
`trdim(X × 2^ℕ) ≤ α`? -/
def PearlR09TrdimProductCantorSetInvariant : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (α : Ordinal.{0}),
    NormalSpace X → T1Space X →
    (TransfiniteCoveringDimLe α X ↔ TransfiniteCoveringDimLe α (X × (ℕ → Bool)))

/-- Kimura's problem on Smirnov weakly infinite-dimensional spaces with `trdim(X) ≥ w(X)⁺`
[pearl-2003-topology-proceedings-problems, Contributed Problems R12, p. 53; Type A (ZFC)]. Does
there exist a Smirnov weakly infinite-dimensional normal `T₁` space `X` satisfying
`trdim(X) ≥ w(X)⁺`? -/
def PearlR12SmirnovWidTrdimAtLeastSuccWeight : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧
    (∀ A B : ℕ → Set X, (∀ n, IsClosed (A n) ∧ IsClosed (B n) ∧ Disjoint (A n) (B n)) →
      ∃ (N : ℕ) (U V : ℕ → Set X),
        (∀ n, IsOpen (U n) ∧ IsOpen (V n) ∧ Disjoint (U n) (V n) ∧ A n ⊆ U n ∧ B n ⊆ V n) ∧
        (⋂ n < N, (U n ∪ V n)ᶜ) = ∅) ∧
    (∃ α : Ordinal.{0}, TransfiniteCoveringDimLe α X) ∧
    ∀ β : Ordinal.{0}, β < (Order.succ (topWeight X)).ord → ¬ TransfiniteCoveringDimLe β X

/-- Charalambous's problem on perfectly normal `ind = 1` spaces with no Lindelöf `trind`
extension [pearl-2003-topology-proceedings-problems, Contributed Problems R21, p. 53;
Type A (ZFC)]. Does there exist a perfectly normal `T₁` space `Y` with `ind(Y) = 1` such that
no Lindelöf Hausdorff space containing `Y` as a dense subspace has transfinite small inductive
dimension? -/
def PearlR21PerfectlyNormalIndOneNoLindelofTrindExt : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y),
    PerfectlyNormalSpace Y ∧ T1Space Y ∧ SmallInductiveDimLe 1 Y ∧ ¬ SmallInductiveDimLe 0 Y ∧
    ∀ (Z : Type) [TopologicalSpace Z] (e : Y → Z),
      LindelofSpace Z → T2Space Z → IsEmbedding e → Dense (range e) →
      ∀ α : Ordinal.{0}, ¬ TransfiniteSmallIndLe α Z

/-- Rudin–Lutzer consistency problem on whether every Q-set is strong
[pearl-2003-topology-proceedings-problems, Contributed Problems S1, p. 53;
Type C (Consistency)]. Is it consistent with ZFC that every finite power of every Q-set is a
Q-set? -/
def PearlS01EveryQSetIsStrong : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsQSet X → ∀ n : ℕ, 1 ≤ n → IsQSet (Fin n → X)

/-- Hofmann's problem on ascending chains of shift-orbit closures in `βℤ \ ℤ`
[pearl-2003-topology-proceedings-problems, Contributed Problems S3, p. 53; Type A (ZFC)]. Does
`βℤ \ ℤ` admit an infinite strictly increasing sequence of shift-orbit closures `cl(O_{p_n})`? -/
def PearlS03ShiftOrbitClosuresBetaIntAscending : Prop :=
  let ZStar := {u : Ultrafilter ℤ // ∀ k : ℤ, u ≠ pure k}
  let Orb (p : ZStar) : Set ZStar :=
    {q : ZStar | ∃ k : ℤ, q.val = p.val.map (fun n : ℤ => n + k)}
  ∃ p : ℕ → ZStar, ∀ n : ℕ, closure (Orb (p n)) ⊂ closure (Orb (p (n + 1)))

/-- Przymusiński's linear orderability problem for Q-sets
[pearl-2003-topology-proceedings-problems, Contributed Problems S8, p. 54; Type A (ZFC)]. Is
every Q-set linearly orderable? -/
def PearlS08QSetLinearlyOrderable : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsQSet X → IsLots X

/-- Yang's problem on Rudin–Keisler incomparable ultrafilters for families of size `< 2^𝔠`
[pearl-2003-topology-proceedings-problems, Contributed Problems S15, p. 55; Type A (ZFC)]. For
every subset `I ⊆ ℕ*` of cardinality strictly less than `2^𝔠`, does there exist `p ∈ ℕ*` that is
Rudin–Keisler incomparable with every `q ∈ I`? -/
def PearlS15RkIncomparablePartnerFewerThanTwoPowC : Prop :=
  ∀ I : Set BetaNatRemainder, #I < (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) →
    ∃ p : BetaNatRemainder, ∀ q ∈ I,
      ¬ IsRudinKeislerBelow p.val q.val ∧ ¬ IsRudinKeislerBelow q.val p.val

/-- Levy's consistency problem on `2`-embedded `ℵ₁`-sized subsets of Isbell–Mrówka `Ψ`-spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems S16, p. 55;
Type C (Consistency)]. Is it consistent with ZFC that there exists a MAD family `𝒜` of size at
least `ℵ₁` such that any two disjoint subfamilies `𝒮, 𝒯 ⊆ 𝒜` with `#𝒮 = ℵ₁` can be separated by
a subset of `ℕ`? -/
def PearlS16PsiSpaceAlephOneNonisolatedTwoEmbedded : Prop :=
  ∃ 𝒜 : Set (Set ℕ), CardinalCharacteristics.IsMADFamily 𝒜 ∧
    (Cardinal.aleph 1 : Cardinal.{0}) ≤ #𝒜 ∧
    ∀ 𝒮 ⊆ 𝒜, #𝒮 = (Cardinal.aleph 1 : Cardinal.{0}) →
      ∀ 𝒯 ⊆ 𝒮, ∃ A : Set ℕ,
        (∀ x ∈ 𝒯, (x \ A).Finite) ∧ ∀ x ∈ 𝒮 \ 𝒯, (x ∩ A).Finite

/-- Tomita's ZFC problem on countably compact group topologies on free abelian groups
[pearl-2003-topology-proceedings-problems, Contributed Problems S22, p. 56; Type A (ZFC)]. Does
there exist in ZFC a nontrivial free abelian group admitting a countably compact Hausdorff
group topology? -/
def PearlS22FreeAbelianGroupCountablyCompactZfc : Prop :=
  ∃ (I G : Type) (_ : CommGroup G) (_ : TopologicalSpace G) (ι : I → G),
    Nonempty I ∧ IsFreeAbelianGroupOn I G ι ∧
    IsTopologicalGroup G ∧ T2Space G ∧ CountablyCompactSpace G

/-- Tomita's ZFC problem on countably compact cancellative semigroups that are not groups
[pearl-2003-topology-proceedings-problems, Contributed Problems S23, p. 56; Type A (ZFC)]. Does
there exist in ZFC a countably compact Hausdorff topological semigroup that is both-sided
cancellative yet not a group? -/
def PearlS23CountablyCompactCancellativeNonGroupZfc : Prop :=
  ∃ (S : Type) (_ : Semigroup S) (_ : TopologicalSpace S),
    Nonempty S ∧ T2Space S ∧ CountablyCompactSpace S ∧
    Continuous (fun p : S × S => p.1 * p.2) ∧
    (∀ a b c : S, a * b = a * c → b = c) ∧
    (∀ a b c : S, b * a = c * a → b = c) ∧
    ¬ ∃ e : S, (∀ x : S, e * x = x ∧ x * e = x) ∧ ∀ x : S, ∃ y : S, x * y = e ∧ y * x = e

/-- Tomita's consistency problem on `p`-compact groups without convergent sequences for all `p`
[pearl-2003-topology-proceedings-problems, Contributed Problems S24, p. 56;
Type C (Consistency)]. Is it consistent with ZFC that for every free ultrafilter `p` on `ℕ`
there exists an infinite `p`-compact Hausdorff topological group without nontrivial convergent
sequences? -/
def PearlS24EveryUltrafilterPCompactGroupNoConvSeq : Prop :=
  ∀ p : Ultrafilter ℕ, IsFreeUltrafilter p →
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G),
      Infinite G ∧ IsTopologicalGroup G ∧ T2Space G ∧ IsPCompactSpace p G ∧
      ¬ HasNontrivialConvergentSequence G

/-- Moore's consistency problem on ccc compacta without `σ`-linked bases mapping onto
`[0, 1]^{ω₁}` [pearl-2003-topology-proceedings-problems, Contributed Problems S25, p. 56;
Type C (Consistency)]. Is it consistent with ZFC that every compact Hausdorff ccc space without
a `σ`-linked base admits a continuous surjection onto `[0, 1]^{ω₁}`? -/
def PearlS25CompactCccNoSigmaLinkedBaseMapsCubeW1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T2Space X → topCellularity X ≤ (ℵ₀ : Cardinal.{0}) →
    (¬ ∃ B : ℕ → Set (Set X),
      (∀ n, ∀ U ∈ B n, ∀ V ∈ B n, (U ∩ V).Nonempty) ∧ IsTopologicalBasis (⋃ n, B n)) →
    ∃ f : X → (OmegaOne → unitInterval), Continuous f ∧ Surjective f

/-- Borges's problem on complete pseudometric subgages of complete uniform spaces
[pearl-2003-topology-proceedings-problems, Contributed Problems U3, p. 57; Type A (ZFC)]. Does
every complete uniform space `(X, 𝒰)` admit a generating subgage `θ` every member of which is a
complete pseudometric? -/
def PearlU03CompleteUniformHasCompletePseudoSubgage : Prop :=
  ∀ (X : Type) [UniformSpace X], CompleteSpace X →
    ∃ θ : Set (X → X → ℝ),
      (∀ p ∈ θ, (∀ x, p x x = 0) ∧ (∀ x y, 0 ≤ p x y) ∧ (∀ x y, p x y = p y x) ∧
        (∀ x y z, p x z ≤ p x y + p y z) ∧
        ∀ s : ℕ → X, (∀ ε : ℝ, 0 < ε → ∃ N, ∀ m ≥ N, ∀ n ≥ N, p (s m) (s n) < ε) →
          ∃ x : X, ∀ ε : ℝ, 0 < ε → ∃ N, ∀ n ≥ N, p (s n) x < ε) ∧
      ∀ E : Set (X × X), E ∈ uniformity X ↔
        ∃ (F : Finset (X → X → ℝ)) (ε : ℝ), 0 < ε ∧ (∀ p ∈ F, p ∈ θ) ∧
          {q : X × X | ∀ p ∈ F, p q.1 q.2 < ε} ⊆ E

/-- Juhász's ZFC problem on undetermined (neutral) point-picking games
[pearl-2003-topology-proceedings-problems, Contributed Problems Y1, p. 58; Type A (ZFC)]. Does
there exist in ZFC a Hausdorff space `X` in which neither player has a winning strategy in the
point-picking game `G_ω^P(X)`? -/
def PearlY01NeutralPointPickingGameZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T2Space X ∧
    (¬ ∃ σ : ∀ n : ℕ, (Fin n → X) → Set X,
      (∀ n h, IsOpen (σ n h) ∧ (σ n h).Nonempty) ∧
      ∀ x : ℕ → X, (∀ n, x n ∈ σ n (fun i : Fin n => x i.val)) → Dense (range x)) ∧
    ¬ ∃ τ : ∀ n : ℕ, (Fin (n + 1) → Set X) → X,
      (∀ n U, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) → τ n U ∈ U ⟨n, Nat.lt_succ_self n⟩) ∧
      ∀ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ (U n).Nonempty) →
        ¬ Dense (range (fun n => τ n (fun i : Fin (n + 1) => U i.val)))

/-! ## Section 9: Peter J. Nyikos, Classic Problems (I–VII) -/

/-- Classic Problem I, Related Problem (2): countable `π`-base point or `βℕ \ ℕ` in compacta
[pearl-2003-topology-proceedings-problems, Classic Problem I, Related (2), p. 76;
Type A (ZFC)]. Does every infinite compact Hausdorff space contain either a point with a
countable local `π`-base or an embedded copy of `βℕ \ ℕ`? -/
def PearlClassic1CompactCountablePiBaseOrBetaNat : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    (∃ x : X, topPiCharacterAt X x ≤ (ℵ₀ : Cardinal.{0})) ∨
    ∃ e : BetaNatRemainder → X, IsEmbedding e

/-- Classic Problem I, Related Problem (3): countable `Δ`-base point in compact `T₅` spaces
[pearl-2003-topology-proceedings-problems, Classic Problem I, Related (3), p. 76;
Type A (ZFC)]. Does every infinite compact hereditarily normal (`T₅`) space contain a point
with a countable local `Δ`-base (a local `π`-base whose every member has `x` in its closure)? -/
def PearlClassic1CompactT5PointCountableDeltaBase : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T5Space X →
    ∃ (x : X) (P : Set (Set X)), P.Countable ∧
      (∀ U ∈ P, IsOpen U ∧ U.Nonempty ∧ x ∈ closure U) ∧
      ∀ W : Set X, IsOpen W → x ∈ W → ∃ U ∈ P, U ⊆ W

/-- Classic Problem I, Problem 3 (and New Classic Nyikos Problem 3): convergent sequence or
surjection onto `[0, 1]^{ω₁}` [pearl-2003-topology-proceedings-problems, Classic Problem I,
Problem 3, p. 77 & New Classic Nyikos Problem 3, p. 100; Type C (Consistency)]. Does every
infinite compact Hausdorff space either contain a nontrivial convergent sequence or admit a
continuous surjection onto `[0, 1]^{ω₁}`? -/
def PearlClassic1CompactConvSeqOrMapsOntoCubeW1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    HasNontrivialConvergentSequence X ∨
    ∃ f : X → (OmegaOne → unitInterval), Continuous f ∧ Surjective f

/-- Classic Problem II, Related Problem (1): collectionwise normality of perfectly normal
spaces with a point-countable base [pearl-2003-topology-proceedings-problems, Classic
Problem II, Related (1), pp. 79–80; Type A (ZFC)]. Is every perfectly normal `T₁` space with a
point-countable base collectionwise normal? -/
def PearlClassic2PerfectlyNormalPcbIsCwn : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    PerfectlyNormalSpace X → T1Space X → HasPointCountableBase X → IsCollectionwiseNormal X

/-- Classic Problem II, Related Problem (2): paracompactness of collectionwise normal spaces
with a point-countable base [pearl-2003-topology-proceedings-problems, Classic Problem II,
Related (2), pp. 79–80; Type A (ZFC)]. Is every collectionwise normal `T₁` space with a
point-countable base paracompact? -/
def PearlClassic2CwnPointCountableBaseParacompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T1Space X → IsCollectionwiseNormal X → HasPointCountableBase X → ParacompactSpace X

/-- Classic Problem III, Related Problem (4): realcompactness of screenable normal spaces of
nonmeasurable cardinality [pearl-2003-topology-proceedings-problems, Classic Problem III,
Related (4), pp. 80–81; Type A (ZFC)]. Is every screenable normal `T₁` space of nonmeasurable
cardinality realcompact? -/
def PearlClassic3ScreenableNormalNonmeasRealcompact : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    NormalSpace X → T1Space X → IsScreenable X →
    (∀ U : Ultrafilter X,
      (∀ A : ℕ → Set X, (∀ n, A n ∈ U) → (⋂ n, A n) ∈ U) → ∃ x : X, U = pure x) →
    IsRealcompactSpace X

/-- Classic Problem III (25 Years Later): first-countable normal screenable nonparacompact space
[pearl-2003-topology-proceedings-problems, Classic Problem III, p. 81; Type A (ZFC)]. Does
there exist a first-countable normal `T₁` screenable space that is not paracompact? -/
def PearlClassic3FirstCountableNormalScreenablePara : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ FirstCountableTopology X ∧ IsScreenable X ∧
    ¬ ParacompactSpace X

/-- Classic Problem IV, Related Problem (3): closed irreducible images of `M₁`-spaces
[pearl-2003-topology-proceedings-problems, Classic Problem IV, Related (3), p. 82;
Type A (ZFC)]. Is every closed irreducible continuous regular `T₁` image of an `M₁`-space an
`M₁`-space? -/
def PearlClassic4ClosedIrreducibleImageOfM1IsM1 : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsM1Space X → RegularSpace Y → T1Space Y → IsClosedMap f → IsIrreducibleMap f → IsM1Space Y

/-- Classic Problem IV (25 Years Later): countable closed union theorem for `M₁`-spaces
[pearl-2003-topology-proceedings-problems, Classic Problem IV, p. 83; Type A (ZFC)]. If a
stratifiable space is a countable union of closed `M₁`-subspaces, must it be an `M₁`-space? -/
def PearlClassic4StratifiableCountableUnionM1IsM1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X] (F : ℕ → Set X),
    IsStratifiableSpace X → (∀ n, IsClosed (F n) ∧ IsM1Space ↥(F n)) → ⋃ n, F n = univ →
    IsM1Space X

/-- Classic Problem IV (25 Years Later): decomposition of stratifiable spaces into closed
`M₁`-subspaces [pearl-2003-topology-proceedings-problems, Classic Problem IV, p. 83;
Type A (ZFC)]. Is every stratifiable space a countable union of closed `M₁`-subspaces? -/
def PearlClassic4EveryStratifiableUnionClosedM1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsStratifiableSpace X →
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ IsM1Space ↥(F n)) ∧ ⋃ n, F n = univ

/-- Classic Problem IV (25 Years Later): representing every `M₁`-space as a perfect image of an
`M₀`-space [pearl-2003-topology-proceedings-problems, Classic Problem IV, p. 83; Type A (ZFC)].
Is every `M₁`-space a perfect continuous image of an `M₀`-space? -/
def PearlClassic4EveryM1IsPerfectImageOfM0 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsM1Space X →
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : Y → X), IsM0Space Y ∧ IsPerfectMap f

/-- Classic Problem IV (25 Years Later): closure of perfect images of `M₀`-spaces under closed
maps [pearl-2003-topology-proceedings-problems, Classic Problem IV, p. 83; Type A (ZFC)]. Is
every closed continuous regular `T₁` image of a perfect image of an `M₀`-space again a perfect
image of an `M₀`-space? -/
def PearlClassic4ClosedImageOfPerfectImageOfM0 : Prop :=
  ∀ (X Y Z : Type) [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (p : X → Y) (f : Y → Z),
    IsM0Space X → IsPerfectMap p → RegularSpace Z → T1Space Z →
    Continuous f → IsClosedMap f → Surjective f →
    ∃ (W : Type) (_ : TopologicalSpace W) (q : W → Z), IsM0Space W ∧ IsPerfectMap q

/-- Classic Problem IV (25 Years Later): zero-dimensional perfect images of `M₀`-spaces
[pearl-2003-topology-proceedings-problems, Classic Problem IV, p. 83; Type A (ZFC)]. Must
every perfect continuous regular `T₁` image of an `M₀`-space that has covering dimension zero
be an `M₀`-space? -/
def PearlClassic4ZeroDimPerfectImageOfM0IsM0 : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsM0Space X → RegularSpace Y → T1Space Y → IsPerfectMap f → CoveringDimLe 0 Y →
    IsM0Space Y

/-- Classic Problem IV (25 Years Later): whether every `EM₃`-space is an `M₁`-space
[pearl-2003-topology-proceedings-problems, Classic Problem IV, p. 83; Type A (ZFC)]. Is every
`EM₃`-space an `M₁`-space? -/
def PearlClassic4EveryEm3SpaceIsM1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsEm3Space X → IsM1Space X

/-- Classic Problem IV (25 Years Later): whether every stratifiable space is an `EM₃`-space
[pearl-2003-topology-proceedings-problems, Classic Problem IV, p. 83; Type A (ZFC)]. Is every
stratifiable space an `EM₃`-space (perfect image of a zero-dimensional stratifiable space)? -/
def PearlClassic4EveryStratifiableIsEm3 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsStratifiableSpace X → IsEm3Space X

/-- Classic Problem IV (25 Years Later): whether every perfect image of an `M₀`-space is a
`μ`-space [pearl-2003-topology-proceedings-problems, Classic Problem IV, p. 84; Type A (ZFC)].
Is every perfect continuous regular `T₁` image of an `M₀`-space a `μ`-space? -/
def PearlClassic4PerfectImageOfM0IsMuSpace : Prop :=
  ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
    IsM0Space X → RegularSpace Y → T1Space Y → IsPerfectMap f → IsMuSpace Y

/-- Classic Problem V (25 Years Later): cardinality of separable compact `T₅` spaces under
`MA + ¬CH` [pearl-2003-topology-proceedings-problems, Classic Problem V, p. 85;
Type B (Conditional)]. Does `MA + ¬CH` imply that every separable compact `T₅` space has
cardinality strictly less than `2^𝔠`? -/
def PearlClassic5MaNotChSepCompactT5CardLtTwoPowC : Prop :=
  MartinsAxiom ∧ (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) →
    ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X → T5Space X → SeparableSpace X → #X < (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0})

/-- Classic Problem V (25 Years Later): sequential compactness of separable compact `T₅` spaces
under `MA + ¬CH` [pearl-2003-topology-proceedings-problems, Classic Problem V, p. 85;
Type B (Conditional)]. Does `MA + ¬CH` imply that every separable compact `T₅` space is
sequentially compact? -/
def PearlClassic5MaNotChSepCompactT5SeqCompact : Prop :=
  MartinsAxiom ∧ (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) →
    ∀ (X : Type) [TopologicalSpace X],
      CompactSpace X → T5Space X → SeparableSpace X → SeqCompactSpace X

/-- Classic Problem V (25 Years Later): convergent sequences in countably tight compact `T₅`
spaces under `MA + ¬CH` [pearl-2003-topology-proceedings-problems, Classic Problem V, p. 86;
Type B (Conditional)]. Does `MA + ¬CH` imply that every infinite compact `T₅` space of
countable tightness contains a nontrivial convergent sequence? -/
def PearlClassic5MaNotChCompactT5CtHasConvSeq : Prop :=
  MartinsAxiom ∧ (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) →
    ∀ (X : Type) [TopologicalSpace X],
      Infinite X → CompactSpace X → T5Space X → CountablyTightSpace X →
      HasNontrivialConvergentSequence X

/-- Classic Problem VI (25 Years Later): Moore–Mrówka under the Continuum Hypothesis
[pearl-2003-topology-proceedings-problems, Classic Problem VI, p. 86; Type B (Conditional)].
Does CH imply the existence of a compact Hausdorff non-sequential space of countable
tightness? -/
def PearlClassic6ChImpliesCompactCtNonSequential : Prop :=
  (𝔠 : Cardinal.{0}) = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ T2Space X ∧ CountablyTightSpace X ∧ ¬ SequentialSpace X

/-- Classic Problem VI, Related Problem E: ZFC separable countably compact countably tight
noncompact regular space [pearl-2003-topology-proceedings-problems, Classic Problem VI, Related
Problem E, pp. 86–88; Type A (ZFC)]. Does there exist in ZFC a separable, countably compact,
countably tight regular `T₁` space that is not compact? -/
def PearlClassic6SepCountablyCompactCtNoncompactZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    RegularSpace X ∧ T1Space X ∧ SeparableSpace X ∧ CountablyCompactSpace X ∧
    CountablyTightSpace X ∧ ¬ CompactSpace X

/-- Classic Problem VII, Related Problem (1) D: ZFC submetrizable pseudonormal space that is
not countably metacompact [pearl-2003-topology-proceedings-problems, Classic Problem VII,
Related (1) Part D, p. 90; Type A (ZFC)]. Does there exist in ZFC a submetrizable pseudonormal
`T₁` space that is not countably metacompact? -/
def PearlClassic7SubmetrizablePseudonormalNonCmZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧ SubmetrizableSpace X ∧ ¬ CountablyMetacompactSpace X ∧
    ∀ F K : Set X, IsClosed F → IsClosed K → F.Countable → Disjoint F K →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ F ⊆ U ∧ K ⊆ V ∧ Disjoint U V

/-! ## Section 10: New Classic Problems (Balogh, Davis, Dow, Nyikos, Tall, Watson) -/

/-- Katětov / Balogh problem on normal non-perfect spaces where `Borel(X) = Baire(X)` in ZFC
[pearl-2003-topology-proceedings-problems, New Classic Problems (Balogh), p. 97;
Type A (ZFC)]. Does there exist in ZFC a normal `T₁` space `X` in which the `σ`-algebra
generated by closed sets equals the `σ`-algebra generated by zero sets, yet `X` is not
perfectly normal? -/
def PearlNewClassicBaloghNormalBorelEqBaireNotPerf : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    NormalSpace X ∧ T1Space X ∧ ¬ PerfectlyNormalSpace X ∧
    SigmaAlgebraGeneratedBy {F : Set X | IsClosed F} =
    SigmaAlgebraGeneratedBy {Z : Set X | IsZeroSet Z}

/-- Katětov / Balogh locally compact problem on `Borel(X) = Baire(X)` in ZFC
[pearl-2003-topology-proceedings-problems, New Classic Problems (Balogh), p. 97;
Type A (ZFC)]. Does there exist in ZFC a locally compact normal Hausdorff space `X` with
`Borel(X) = Baire(X)` that is not perfectly normal? -/
def PearlNewClassicBaloghLocCompBorelEqBaireNotPerf : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    LocallyCompactSpace X ∧ NormalSpace X ∧ T2Space X ∧ ¬ PerfectlyNormalSpace X ∧
    SigmaAlgebraGeneratedBy {F : Set X | IsClosed F} =
    SigmaAlgebraGeneratedBy {Z : Set X | IsZeroSet Z}

/-- Davis's Question 1 on symmetrizable Dowker spaces
[pearl-2003-topology-proceedings-problems, New Classic Problems (Davis), Question 1, p. 98;
Type A (ZFC)]. Does there exist a symmetrizable Dowker space? -/
def PearlNewClassicDavisSymmetrizableDowkerSpace : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X), IsDowkerSpace X ∧ IsSymmetrizable X

/-- Dow's Question 1 on remote points of spaces with an open ccc non-pseudocompact piece under
CH [pearl-2003-topology-proceedings-problems, New Classic Problems (Dow), Question 1, p. 99;
Type B (Conditional)]. Does CH imply that every non-pseudocompact Tychonoff space containing a
nonempty open ccc subset with non-pseudocompact closure has a remote point? -/
def PearlNewClassicDowChOpenCccHasRemotePoints : Prop :=
  (𝔠 : Cardinal.{0}) = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∀ (X : Type) [TopologicalSpace X], T35Space X → ¬ PseudocompactSpace X →
      (∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ topCellularity ↥U ≤ (ℵ₀ : Cardinal.{0}) ∧
        ¬ PseudocompactSpace ↥(closure U)) →
      ∃ p : StoneCech X, IsRemotePoint p

/-- Dow's conjecture on remote points of ccc spaces of weight `< ℵ_ω` under CH
[pearl-2003-topology-proceedings-problems, New Classic Problems (Dow), Question 1 Notes, p. 99;
Type B (Conditional)]. Does CH imply that every non-pseudocompact ccc Tychonoff space of weight
strictly less than `ℵ_ω` has a remote point? -/
def PearlNewClassicDowChCccWeightLtAlephOmegaRemote : Prop :=
  (𝔠 : Cardinal.{0}) = (Cardinal.aleph 1 : Cardinal.{0}) →
    ∀ (X : Type) [TopologicalSpace X],
      T35Space X → ¬ PseudocompactSpace X → topCellularity X ≤ (ℵ₀ : Cardinal.{0}) →
      topWeight X < (Cardinal.aleph Ordinal.omega0 : Cardinal.{0}) →
      ∃ p : StoneCech X, IsRemotePoint p

/-- Dow's Question 3 on discrete products with remote points for arbitrary Tychonoff spaces
[pearl-2003-topology-proceedings-problems, New Classic Problems (Dow), Question 3, p. 99;
Type A (ZFC)]. For every nonempty Tychonoff space `X`, does there exist a discrete space `κ`
such that `κ × X` has a remote point? -/
def PearlNewClassicDowEveryTychonoffDiscreteRemote : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Nonempty X → T35Space X →
    ∃ (κ : Type) (_ : TopologicalSpace κ), DiscreteTopology κ ∧
      ∃ p : StoneCech (κ × X), IsRemotePoint p

/-- Dow's Question 4 (singular cardinal case): weak `P_{κ⁺}`-points in `U(κ)` for singular `κ`
[pearl-2003-topology-proceedings-problems, New Classic Problems (Dow), Question 4, pp. 99–100;
Type A (ZFC)]. For every infinite singular cardinal `κ` (such as `ℵ_ω`), does the uniform
ultrafilter space `U(κ)` contain a weak `P_{κ⁺}`-point? -/
def PearlNewClassicDowSingularKappaWeakPPoint : Prop :=
  ∀ κ : Type, (ℵ₀ : Cardinal.{0}) ≤ #κ → (Cardinal.ord #κ).cof < #κ →
    ∃ p : SubuniformUltrafilterSpace κ #κ,
      ∀ S : Set (SubuniformUltrafilterSpace κ #κ), #S ≤ #κ → p ∉ S → p ∉ closure S

/-- Dow's Question 5 on the Frolík property of `βω₁`
[pearl-2003-topology-proceedings-problems, New Classic Problems (Dow), Question 5, p. 100;
Type A (ZFC)]. Do there exist `p, q ∈ U(ω₁)` and topological embeddings `f, g : βω₁ → βω₁`
with `f p = g q`, yet no topological embedding of `βω₁` into itself sends `p` to `q` or `q` to
`p`? -/
def PearlNewClassicDowBetaOmegaOneFrolikProperty : Prop :=
  let U1 := SubuniformUltrafilterSpace OmegaOne (Cardinal.aleph 1 : Cardinal.{0})
  ∃ (p q : U1) (f g : Ultrafilter OmegaOne → Ultrafilter OmegaOne),
    IsEmbedding f ∧ IsEmbedding g ∧ f p.val = g q.val ∧
    (¬ ∃ h : Ultrafilter OmegaOne → Ultrafilter OmegaOne, IsEmbedding h ∧ h p.val = q.val) ∧
    ¬ ∃ h : Ultrafilter OmegaOne → Ultrafilter OmegaOne, IsEmbedding h ∧ h q.val = p.val

/-- Hušek / Nyikos Problem 4 on convergent `ω`- or `ω₁`-sequences in compact Hausdorff spaces
[pearl-2003-topology-proceedings-problems, New Classic Problems (Nyikos), Problem 4, p. 100;
Type C (Consistency)]. Does every infinite compact Hausdorff space contain either a nontrivial
convergent `ω`-sequence or a nontrivial convergent `ω₁`-sequence? -/
def PearlNewClassicNyikosHusekCompactOmegaOrW1Seq : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    HasNontrivialConvergentSequence X ∨
    ∃ (s : OmegaOne → X) (x : X), Injective s ∧ Tendsto s atTop (𝓝 x)

/-- Juhász / Nyikos Problem 5 on first-countable points or convergent `ω₁`-sequences in compacta
[pearl-2003-topology-proceedings-problems, New Classic Problems (Nyikos), Problem 5, p. 100;
Type C (Consistency)]. Does every infinite compact Hausdorff space contain either a point of
countable character or a nontrivial convergent `ω₁`-sequence? -/
def PearlNewClassicNyikosJuhaszCompactC1OrW1Seq : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    (∃ x : X, topCharacterAt X x ≤ (ℵ₀ : Cardinal.{0})) ∨
    ∃ (s : OmegaOne → X) (x : X), Injective s ∧ Tendsto s atTop (𝓝 x)

/-- Nyikos's Problem 6 on closed subspaces with a nonisolated point of character `≤ ℵ₁`
[pearl-2003-topology-proceedings-problems, New Classic Problems (Nyikos), Problem 6, p. 100;
Type A (ZFC)]. Does every infinite compact Hausdorff space admit a closed subspace containing
a nonisolated point of character at most `ℵ₁`? -/
def PearlNewClassicNyikosClosedSubNonisoCharLeW1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X], Infinite X → CompactSpace X → T2Space X →
    ∃ (F : Set X) (x : ↥F), IsClosed F ∧ ¬ IsOpen ({x} : Set ↥F) ∧
      topCharacterAt ↥F x ≤ (Cardinal.aleph 1 : Cardinal.{0})

/-- Nyikos's Problem 8 on `𝔭 > ℵ₁` and convergent sequences in countably tight compacta
[pearl-2003-topology-proceedings-problems, New Classic Problems (Nyikos), Problem 8, p. 101;
Type B (Conditional)]. Does `𝔭 > ℵ₁` imply that every infinite compact Hausdorff space of
countable tightness contains a nontrivial convergent sequence? -/
def PearlNewClassicNyikosPGtW1CompactCtHasConvSeq : Prop :=
  (Cardinal.aleph 1 : Cardinal.{0}) < CardinalCharacteristics.pseudoIntersectionNumber →
    ∀ (X : Type) [TopologicalSpace X],
      Infinite X → CompactSpace X → T2Space X → CountablyTightSpace X →
      HasNontrivialConvergentSequence X

/-- Nyikos's Problem 10 on ZFC separable uncountable scattered `T₅` spaces
[pearl-2003-topology-proceedings-problems, New Classic Problems (Nyikos), Problem 10, p. 101;
Type A (ZFC)]. Does there exist in ZFC a separable, uncountable, scattered, hereditarily normal
(`T₅`) space? -/
def PearlNewClassicNyikosSepUncountScatteredT5Zfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T5Space X ∧ SeparableSpace X ∧ ¬ Countable X ∧ ScatteredSpace X

/-- Nyikos's Problem 10' on `2^{ℵ₀} < 2^{ℵ₁}` without hereditarily normal S-spaces
[pearl-2003-topology-proceedings-problems, New Classic Problems (Nyikos), Problem 10', p. 101;
Type C (Consistency)]. Is it consistent with ZFC that `2^{ℵ₀} < 2^{ℵ₁}` and every hereditarily
separable `T₅` space is Lindelöf? -/
def PearlNewClassicNyikosCardIneqNoT5SSpaces : Prop :=
  (𝔠 : Cardinal.{0}) < (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) ∧
  ∀ (X : Type) [TopologicalSpace X], T5Space X → HereditarilySeparableSpace X → LindelofSpace X

/-- Nyikos's Problem 11 on small character of separable compact `T₅` spaces
[pearl-2003-topology-proceedings-problems, New Classic Problems (Nyikos), Problem 11, p. 101;
Type C (Consistency)]. Is it consistent with ZFC that every separable compact `T₅` space has
character strictly less than `𝔠`? -/
def PearlNewClassicNyikosSepCompactT5CharLtC : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    CompactSpace X → T5Space X → SeparableSpace X → topCharacter X < (𝔠 : Cardinal.{0})

/-- Tall's `2^{ℵ₁}` bound for Lindelöf Hausdorff spaces with `G_δ` points
[pearl-2003-topology-proceedings-problems, New Classic Problems (Tall), p. 102;
Type C (Consistency)]. Does every Lindelöf Hausdorff space with `G_δ` points have cardinality
at most `2^{ℵ₁}`? -/
def PearlNewClassicTallLindelofT2GDeltaCardLeExpW1 : Prop :=
  ∀ (X : Type) [TopologicalSpace X],
    T2Space X → LindelofSpace X → topPseudocharacter X ≤ (ℵ₀ : Cardinal.{0}) →
    #X ≤ (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0})

/-- Watson's Problem 1 on more than `𝔠` pairwise `T₁`-complementary topologies on the continuum
[pearl-2003-topology-proceedings-problems, New Classic Problems (Watson), Problem 1, p. 102;
Type A (ZFC)]. Do there exist in ZFC strictly more than `𝔠` pairwise `T₁`-complementary
topologies on `ℝ`? -/
def PearlNewClassicWatsonMoreThanCT1Complementary : Prop :=
  ∃ (ι : Type) (t : ι → TopologicalSpace ℝ),
    (𝔠 : Cardinal.{0}) < #ι ∧ (∀ i, @T1Space ℝ (t i)) ∧
    ∀ i j : ι, i ≠ j → t i ⊓ t j = ⊥ ∧
      ∀ U : Set ℝ, (@IsOpen ℝ (t i ⊔ t j) U ↔ U = ∅ ∨ Uᶜ.Finite)

/-- Steprāns–Watson Problem 1(2) on infinitely many pairwise `T₁`-complementary Hausdorff
topologies [pearl-2003-topology-proceedings-problems, New Classic Problems (Watson), Problem
1(2), p. 103; Type A (ZFC)]. Do there exist an infinite set `X` and infinitely many pairwise
`T₁`-complementary Hausdorff topologies on `X`? -/
def PearlNewClassicWatsonInfT1ComplementaryT2 : Prop :=
  ∃ (X : Type) (t : ℕ → TopologicalSpace X),
    (∀ n, @T2Space X (t n)) ∧
    ∀ m n : ℕ, m ≠ n → t m ⊓ t n = ⊥ ∧
      ∀ U : Set X, (@IsOpen X (t m ⊔ t n) U ↔ U = ∅ ∨ Uᶜ.Finite)

/-- Watson's Problem 2 on linear lower bounds for pairwise complementary `T₀` topologies on
finite sets [pearl-2003-topology-proceedings-problems, New Classic Problems (Watson), Problem
2, p. 103; Type A (ZFC)]. Does there exist `ε > 0` such that every `n`-element set (`n ≥ 2`)
admits at least `ε · n` pairwise complementary `T₀` topologies? -/
def PearlNewClassicWatsonLinearLowerBoundFiniteT0 : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∀ n : ℕ, 2 ≤ n →
    ∃ (k : ℕ) (t : Fin k → TopologicalSpace (Fin n)),
      ε * (n : ℝ) ≤ (k : ℝ) ∧ (∀ i, @T0Space (Fin n) (t i)) ∧
      ∀ i j : Fin k, i ≠ j → t i ⊓ t j = ⊥ ∧ t i ⊔ t j = ⊤

/-- Watson's Problem 4 on representing every finite lattice as an interval of topologies
[pearl-2003-topology-proceedings-problems, New Classic Problems (Watson), Problem 4, p. 103;
Type A (ZFC)]. Can every finite lattice be realized up to order isomorphism as the interval
`[t₁, t₂]` of all topologies between two topologies on some set? -/
def PearlNewClassicWatsonFiniteLatticeIntervalTop : Prop :=
  ∀ (L : Type) [Finite L] [Lattice L],
    ∃ (X : Type) (t₁ t₂ : TopologicalSpace X), t₁ ≤ t₂ ∧
      Nonempty (L ≃o {t : TopologicalSpace X // t₁ ≤ t ∧ t ≤ t₂})

/-- Balogh's Problem 6(1) on para-Lindelöf collectionwise normal Dowker spaces
[pearl-2003-topology-proceedings-problems, New Classic Problems (Watson/Balogh), Problem 6(1),
p. 104; Type A (ZFC)]. Does there exist a para-Lindelöf, collectionwise normal Dowker space? -/
def PearlNewClassicBaloghParalindelofCwnDowker : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsDowkerSpace X ∧ IsCollectionwiseNormal X ∧ IsParaLindelof X

/-- Balogh's Problem 6(3) on meta-Lindelöf collectionwise normal first-countable Dowker spaces
[pearl-2003-topology-proceedings-problems, New Classic Problems (Watson/Balogh), Problem 6(3),
p. 104; Type A (ZFC)]. Does there exist a meta-Lindelöf, collectionwise normal,
first-countable Dowker space? -/
def PearlNewClassicBaloghMetaLindelofCwnC1Dowker : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    IsDowkerSpace X ∧ IsCollectionwiseNormal X ∧ IsMetaLindelof X ∧ FirstCountableTopology X

/-- Burke's Problem 6(4) on meta-Lindelöf collectionwise normal countably paracompact
nonparacompact spaces [pearl-2003-topology-proceedings-problems, New Classic Problems
(Watson/Burke), Problem 6(4), p. 104; Type A (ZFC)]. Does there exist a meta-Lindelöf,
collectionwise normal, countably paracompact `T₁` space that is not paracompact? -/
def PearlNewClassicBurkeMetaLindelofCwnCpNonpara : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    T1Space X ∧ IsCollectionwiseNormal X ∧ CountablyParacompactSpace X ∧
    IsMetaLindelof X ∧ ¬ ParacompactSpace X

/-- Cvid's problem on countable connected Hausdorff spaces whose connected sets form a filter
[pearl-2003-topology-proceedings-problems, New Classic Problems (Watson), Problem 10 Notes,
p. 104; Type A (ZFC)]. Does there exist a countably infinite connected Hausdorff space in which
the family of nondegenerate connected subsets is closed under finite intersections and
supersets? -/
def PearlNewClassicCvidCountableConnectedT2Filter : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ Countable X ∧ T2Space X ∧ ConnectedSpace X ∧
    (∀ A B : Set X, IsConnected A → A.Nontrivial → IsConnected B → B.Nontrivial →
      IsConnected (A ∩ B) ∧ (A ∩ B).Nontrivial) ∧
    ∀ A B : Set X, IsConnected A → A.Nontrivial → A ⊆ B → IsConnected B

/-- Watson's Problem 10 / Gruenhage Question 3 on spaces whose nondegenerate connected sets are
precisely the cofinite sets in ZFC [pearl-2003-topology-proceedings-problems, New Classic
Problems (Watson), Problem 10, pp. 104–105; Type A (ZFC)]. Does there exist in ZFC an infinite
Tychonoff space in which a nondegenerate subset is connected if and only if it is cofinite? -/
def PearlNewClassicWatsonCofiniteConnectedTychZfc : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ T35Space X ∧
    ∀ S : Set X, S.Nontrivial → (IsConnected S ↔ Sᶜ.Finite)

/-- Gruenhage's Question 1 on uncountable Tychonoff spaces whose nondegenerate connected sets
are precisely the `co-< |X|` sets [pearl-2003-topology-proceedings-problems, New Classic
Problems (Watson/Gruenhage), p. 105; Type A (ZFC)]. Does there exist an uncountable Tychonoff
space `X` in which a nondegenerate subset `S` is connected if and only if `#(Sᶜ) < #X`? -/
def PearlNewClassicGruenhageCoLessCardConnected : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    ¬ Countable X ∧ T35Space X ∧
    ∀ S : Set X, S.Nontrivial → (IsConnected S ↔ #((Sᶜ : Set X)) < #X)

/-- Gruenhage's Question 2 on paracompact spaces whose nondegenerate connected sets are
precisely the cofinite sets [pearl-2003-topology-proceedings-problems, New Classic Problems
(Watson/Gruenhage), p. 105; Type A (ZFC)]. Does there exist an infinite paracompact Hausdorff
space in which a nondegenerate subset is connected if and only if it is cofinite? -/
def PearlNewClassicGruenhageParacompactCofinConn : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X),
    Infinite X ∧ ParacompactSpace X ∧ T2Space X ∧
    ∀ S : Set X, S.Nontrivial → (IsConnected S ↔ Sᶜ.Finite)

end TopologyByExample.OpenProblems.PearlTopologyProceedings1
